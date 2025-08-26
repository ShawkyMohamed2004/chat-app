import 'package:chat_app/core/utils/date_helper.dart';
import 'package:chat_app/core/localization/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:convert';

class ChatProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _chats = [];
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<Map<String, dynamic>> get chats => _chats;

  // Initialize provider and load saved chats
  ChatProvider() {
    _loadChatsFromFirestore();
  }

  // Load chats from Firestore
  Future<void> _loadChatsFromFirestore() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      final userChatsDoc = await _firestore
          .collection('user_chats')
          .doc(user.uid)
          .get();

      if (userChatsDoc.exists) {
        final data = userChatsDoc.data() as Map<String, dynamic>;
        final chatsData = data['chats'] as List<dynamic>? ?? [];

        _chats = chatsData.map((chat) {
          final chatMap = Map<String, dynamic>.from(chat);
          // Convert Firestore Timestamps back to DateTime
          if (chatMap['messages'] != null) {
            chatMap['messages'] = (chatMap['messages'] as List).map((message) {
              if (message['timestamp'] is Timestamp) {
                message['timestamp'] = (message['timestamp'] as Timestamp)
                    .toDate();
              }
              return message;
            }).toList();
          }
          return chatMap;
        }).toList();

        notifyListeners();
      }
    } catch (e) {
      print('Error loading chats from Firestore: $e');
      // Fallback to local storage
      _loadChatsLocal();
    }
  }

  // Load chats from SharedPreferences (fallback)
  Future<void> _loadChatsLocal() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final chatsString = prefs.getString('saved_chats');
      if (chatsString != null) {
        final List<dynamic> chatsJson = json.decode(chatsString);
        _chats = chatsJson.map((chat) {
          // Convert timestamp strings back to DateTime objects for messages
          if (chat['messages'] != null) {
            chat['messages'] = (chat['messages'] as List).map((message) {
              if (message['timestamp'] is String) {
                message['timestamp'] = DateTime.parse(message['timestamp']);
              }
              return message;
            }).toList();
          }
          return Map<String, dynamic>.from(chat);
        }).toList();
        notifyListeners();
      }
    } catch (e) {
      print('Error loading chats: $e');
    }
  }

  // Main save function that tries Firestore first, then local
  Future<void> _saveChats() async {
    await _saveChatsToFirestore();
  }

  // Save chats to Firestore
  Future<void> _saveChatsToFirestore() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      // Convert DateTime objects to Firestore Timestamps
      final chatsToSave = _chats.map((chat) {
        final chatCopy = Map<String, dynamic>.from(chat);
        if (chatCopy['messages'] != null) {
          chatCopy['messages'] = (chatCopy['messages'] as List).map((message) {
            final messageCopy = Map<String, dynamic>.from(message);
            if (messageCopy['timestamp'] is DateTime) {
              messageCopy['timestamp'] = Timestamp.fromDate(
                messageCopy['timestamp'],
              );
            }
            return messageCopy;
          }).toList();
        }
        return chatCopy;
      }).toList();

      await _firestore.collection('user_chats').doc(user.uid).set({
        'chats': chatsToSave,
        'lastUpdated': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print('Error saving chats to Firestore: $e');
      // Fallback to local storage
      _saveChatsLocal();
    }
  }

  // Save chats to SharedPreferences (fallback)
  Future<void> _saveChatsLocal() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      // Convert DateTime objects to strings for JSON serialization
      final chatsToSave = _chats.map((chat) {
        final chatCopy = Map<String, dynamic>.from(chat);
        if (chatCopy['messages'] != null) {
          chatCopy['messages'] = (chatCopy['messages'] as List).map((message) {
            final messageCopy = Map<String, dynamic>.from(message);
            if (messageCopy['timestamp'] is DateTime) {
              messageCopy['timestamp'] = messageCopy['timestamp']
                  .toIso8601String();
            }
            return messageCopy;
          }).toList();
        }
        return chatCopy;
      }).toList();

      await prefs.setString('saved_chats', json.encode(chatsToSave));
    } catch (e) {
      print('Error saving chats: $e');
    }
  }

  // Call this when user logs in to load their chats
  Future<void> loadUserChats() async {
    await _loadChatsFromFirestore();
  }

  void addChat(String userName, String userEmail) {
    // Check if chat already exists
    bool chatExists = _chats.any((chat) => chat['email'] == userEmail);

    if (!chatExists) {
      _chats.insert(0, {
        'name': userName,
        'email': userEmail,
        'lastMessage': '',
        'timestamp': 'الآن',
        'unreadCount': 0,
        'isOnline': true,
        'messages': [],
      });
      notifyListeners();
      _saveChats(); // Save after adding chat
    }
  }

  void updateLastMessage(String userEmail, String message) {
    int chatIndex = _chats.indexWhere((chat) => chat['email'] == userEmail);
    if (chatIndex != -1) {
      _chats[chatIndex]['lastMessage'] = message;
      _chats[chatIndex]['timestamp'] = _formatTime(DateTime.now());

      // Move chat to top
      var chat = _chats.removeAt(chatIndex);
      _chats.insert(0, chat);

      notifyListeners();
      _saveChats(); // Save after updating message
    }
  }

  // Save individual message to Firestore (for better organization)
  Future<void> _saveMessageToFirestore(
    String userEmail,
    Map<String, dynamic> message,
  ) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      // Create chat ID from emails (consistent for both users)
      String chatId = _createChatId(user.email ?? '', userEmail);

      await _firestore
          .collection('chats')
          .doc(chatId)
          .collection('messages')
          .add({
            ...message,
            'senderEmail': user.email,
            'receiverEmail': userEmail,
            'timestamp': FieldValue.serverTimestamp(),
          });
    } catch (e) {
      print('Error saving message to Firestore: $e');
    }
  }

  // Load messages for specific chat from Firestore
  Future<void> loadMessagesForChat(String userEmail) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      String chatId = _createChatId(user.email ?? '', userEmail);

      final messagesSnapshot = await _firestore
          .collection('chats')
          .doc(chatId)
          .collection('messages')
          .orderBy('timestamp', descending: false)
          .get();

      if (messagesSnapshot.docs.isNotEmpty) {
        int chatIndex = _chats.indexWhere((chat) => chat['email'] == userEmail);
        if (chatIndex != -1) {
          List<Map<String, dynamic>> messages = messagesSnapshot.docs.map((
            doc,
          ) {
            final data = doc.data();
            return {
              'message': data['message'],
              'isMe': data['senderEmail'] == user.email,
              'timestamp':
                  (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
            };
          }).toList();

          _chats[chatIndex]['messages'] = messages;
          notifyListeners();
        }
      }
    } catch (e) {
      print('Error loading messages for chat: $e');
    }
  }

  // Create consistent chat ID from two emails
  String _createChatId(String email1, String email2) {
    List<String> emails = [email1, email2];
    emails.sort(); // Sort to ensure consistent ID
    return emails.join('_');
  }

  void addMessage(String userEmail, String message, bool isMe) {
    int chatIndex = _chats.indexWhere((chat) => chat['email'] == userEmail);
    if (chatIndex != -1) {
      List<Map<String, dynamic>> messages = List<Map<String, dynamic>>.from(
        _chats[chatIndex]['messages'],
      );

      final messageData = {
        'message': message,
        'isMe': isMe,
        'timestamp': DateTime.now(),
      };

      messages.add(messageData);
      _chats[chatIndex]['messages'] = messages;

      updateLastMessage(userEmail, message);

      // Save to both local and Firestore
      _saveChats();
      _saveMessageToFirestore(userEmail, messageData);
    }
  }

  List<Map<String, dynamic>> getMessages(String userEmail) {
    int chatIndex = _chats.indexWhere((chat) => chat['email'] == userEmail);
    if (chatIndex != -1) {
      return List<Map<String, dynamic>>.from(_chats[chatIndex]['messages']);
    }
    return [];
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final messageDate = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (messageDate == today) {
      // إذا كان اليوم، اعرض الوقت فقط
      final hour = dateTime.hour;
      final minute = dateTime.minute;
      final period = hour >= 12
          ? (AppStrings.isArabic ? 'م' : 'PM')
          : (AppStrings.isArabic ? 'ص' : 'AM');
      final displayHour = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
      return '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
    } else {
      // إذا لم يكن اليوم، استخدم التنسيق الأصلي
      return DateHelper.formatChatTime(dateTime);
    }
  }

  void clearChat(String userEmail) {
    int chatIndex = _chats.indexWhere((chat) => chat['email'] == userEmail);
    if (chatIndex != -1) {
      _chats[chatIndex]['messages'] = [];
      _chats[chatIndex]['lastMessage'] = '';
      _chats[chatIndex]['timestamp'] = _formatTime(DateTime.now());
      _chats[chatIndex]['unreadCount'] = 0;
      notifyListeners();
      _saveChats(); // Save after clearing chat
    }
  }

  // Method to delete a chat completely
  void deleteChat(String userEmail) {
    _chats.removeWhere((chat) => chat['email'] == userEmail);
    notifyListeners();
    _saveChats();
  }
}
