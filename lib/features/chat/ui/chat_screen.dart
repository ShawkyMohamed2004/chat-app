import 'package:chat_app/features/chat/logic/chat_provider.dart';
import 'package:chat_app/features/profile/ui/contact_profile_screen.dart';
import 'package:chat_app/core/utils/date_helper.dart';
import 'package:chat_app/core/utils/avatar_helper.dart';
import 'package:chat_app/core/localization/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatefulWidget {
  final String userName;
  final String userEmail;

  const ChatScreen({
    super.key,
    required this.userName,
    required this.userEmail,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  List<ChatMessage> messages = [];
  bool _showFloatingDate = false;

  @override
  void initState() {
    super.initState();

    // Load messages from Firestore and local storage
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final chatProvider = context.read<ChatProvider>();
      await chatProvider.loadMessagesForChat(widget.userEmail);

      // Load messages from ChatProvider
      final savedMessages = chatProvider.getMessages(widget.userEmail);
      setState(() {
        messages = savedMessages
            .map(
              (msg) => ChatMessage(
                message: msg['message'],
                isMe: msg['isMe'],
                timestamp: msg['timestamp'],
              ),
            )
            .toList();
      });
    });

    // Listen to scroll changes
    _scrollController.addListener(_onScrollChanged);
  }

  void _onScrollChanged() {
    // إظهار التاريخ العائم عندما نسكرول لأعلى من الموضع الأصلي
    if (_scrollController.hasClients) {
      final bool shouldShow =
          _scrollController.offset > 100; // إظهار بعد سكرول 100 بكسل
      if (_showFloatingDate != shouldShow) {
        setState(() {
          _showFloatingDate = shouldShow;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            AvatarHelper.buildAvatar(
              name: widget.userName,
              radius: 18,
              fontSize: 16,
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.userName,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    AppStrings.onlineNow,
                    style: TextStyle(
                      fontSize: 12,
                      color: Color.fromARGB(255, 255, 255, 255),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              // TODO: Voice call
            },
            icon: Icon(Icons.call),
          ),
          IconButton(
            onPressed: () {
              // TODO: Video call
            },
            icon: Icon(Icons.videocam),
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              switch (value) {
                case 'view_profile':
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ContactProfileScreen(
                        userName: widget.userName,
                        userEmail: widget.userEmail,
                      ),
                    ),
                  );
                  break;
                case 'media':
                  // TODO: View shared media
                  break;
                case 'mute':
                  // TODO: Mute notifications
                  break;
                case 'clear_chat':
                  _clearChat();
                  break;
                case 'block':
                  // TODO: Block contact
                  break;
              }
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              PopupMenuItem<String>(
                value: 'view_profile',
                child: Row(
                  children: [
                    Icon(Icons.person, size: 20, color: Color(0xFF128C7E)),
                    SizedBox(width: 8),
                    Text(AppStrings.viewProfile),
                  ],
                ),
              ),
              PopupMenuItem<String>(
                value: 'media',
                child: Row(
                  children: [
                    Icon(Icons.photo_library, size: 20, color: Colors.green),
                    SizedBox(width: 8),
                    Text(AppStrings.sharedMedia),
                  ],
                ),
              ),
              PopupMenuItem<String>(
                value: 'mute',
                child: Row(
                  children: [
                    Icon(
                      Icons.notifications_off,
                      size: 20,
                      color: Colors.orange,
                    ),
                    SizedBox(width: 8),
                    Text(AppStrings.muteNotifications),
                  ],
                ),
              ),
              PopupMenuDivider(),
              PopupMenuItem<String>(
                value: 'clear_chat',
                child: Row(
                  children: [
                    Icon(Icons.delete_outline, size: 20, color: Colors.red),
                    SizedBox(width: 8),
                    Text(
                      AppStrings.clearChat,
                      style: TextStyle(color: Colors.red),
                    ),
                  ],
                ),
              ),
              PopupMenuItem<String>(
                value: 'block',
                child: Row(
                  children: [
                    Icon(Icons.block, size: 20, color: Colors.red),
                    SizedBox(width: 8),
                    Text(
                      AppStrings.blockUser,
                      style: TextStyle(color: Colors.red),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF7F8FC), Color(0xFFECE7E1)],
            stops: [0.0, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // WhatsApp-like pattern overlay
            Positioned.fill(
              child: Opacity(
                opacity: 0.08,
                child: Image.asset(
                  'assets/images/chat_bg_pattern.png',
                  repeat: ImageRepeat.repeat,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(); // Fallback if image not found
                  },
                ),
              ),
            ),

            Column(
              children: [
                // Messages List
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    padding: EdgeInsets.fromLTRB(8, 16, 8, 8),
                    itemCount: _getItemsWithDates().length,
                    itemBuilder: (context, index) {
                      final item = _getItemsWithDates()[index];
                      if (item['type'] == 'date') {
                        return _buildDateSeparator(item['date']);
                      } else {
                        return ChatBubble(message: item['message']);
                      }
                    },
                  ),
                ),

                // Message Input
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.2),
                        spreadRadius: 1,
                        blurRadius: 3,
                        offset: Offset(0, -1),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          // TODO: Show attachment options
                          _showAttachmentOptions();
                        },
                        icon: Icon(Icons.attach_file, color: Colors.grey[600]),
                      ),
                      Expanded(
                        child: TextField(
                          controller: _messageController,
                          decoration: InputDecoration(
                            hintText: AppStrings.typeMessage,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25),
                              borderSide: BorderSide(color: Color(0xFF128C7E)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25),
                              borderSide: BorderSide(
                                color: Color(0xFF128C7E),
                                width: 2,
                              ),
                            ),
                            filled: true,
                            fillColor: Colors.grey[100],
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                          ),
                          maxLines: null,
                          textInputAction: TextInputAction.newline,
                        ),
                      ),
                      SizedBox(width: 8),
                      FloatingActionButton.small(
                        onPressed: _sendMessage,
                        child: Icon(Icons.send, color: Colors.white),
                        backgroundColor: Color(0xFF25D366),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Floating Date (يظهر عند السكرول لأعلى)
            if (_showFloatingDate && messages.isNotEmpty)
              Positioned(
                top: 20,
                left: 0,
                right: 0,
                child: Center(
                  child: AnimatedOpacity(
                    opacity: _showFloatingDate ? 1.0 : 0.0,
                    duration: Duration(milliseconds: 300),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.3),
                            blurRadius: 10,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Text(
                        _getLatestMessageDate(),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    final message = ChatMessage(
      message: _messageController.text.trim(),
      isMe: true,
      timestamp: DateTime.now(),
    );

    setState(() {
      messages.add(message);
      _messageController.clear();
    });

    // Save message to ChatProvider
    context.read<ChatProvider>().addMessage(
      widget.userEmail,
      message.message,
      message.isMe,
    );

    // Scroll to bottom
    Future.delayed(Duration(milliseconds: 100), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });

    // TODO: Send message to Firebase
  }

  void _showAttachmentOptions() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.3),
      builder: (BuildContext context) {
        return Container(
          height: 280,
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: Offset(0, -5),
              ),
            ],
          ),
          child: Column(
            children: [
              // Handle indicator
              Container(
                margin: EdgeInsets.only(top: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: Row(
                  children: [
                    Text(
                      AppStrings.isArabic ? 'إرسال وسائط' : 'Send Media',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF128C7E),
                      ),
                    ),
                  ],
                ),
              ),

              // Options in a grid layout
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  padding: EdgeInsets.all(16),
                  childAspectRatio: 2.5,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: [
                    _buildAttachmentOption(
                      icon: Icons.image_outlined,
                      label: AppStrings.image,
                      color: Colors.purple,
                      onTap: () {
                        Navigator.pop(context);
                        // TODO: Pick image
                      },
                    ),
                    _buildAttachmentOption(
                      icon: Icons.videocam_outlined,
                      label: AppStrings.video,
                      color: Colors.red,
                      onTap: () {
                        Navigator.pop(context);
                        // TODO: Pick video
                      },
                    ),
                    _buildAttachmentOption(
                      icon: Icons.insert_drive_file_outlined,
                      label: AppStrings.file,
                      color: Colors.orange,
                      onTap: () {
                        Navigator.pop(context);
                        // TODO: Pick file
                      },
                    ),
                    _buildAttachmentOption(
                      icon: Icons.location_on_outlined,
                      label: AppStrings.location,
                      color: Colors.green,
                      onTap: () {
                        Navigator.pop(context);
                        // TODO: Share location
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAttachmentOption({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 24),
            SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(color: color, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _getItemsWithDates() {
    List<Map<String, dynamic>> items = [];
    String? lastDate;

    for (int i = 0; i < messages.length; i++) {
      final message = messages[i];
      final messageDate = DateHelper.formatChatTime(message.timestamp);

      if (lastDate != messageDate) {
        items.add({'type': 'date', 'date': messageDate});
        lastDate = messageDate;
      }

      items.add({'type': 'message', 'message': message});
    }

    return items;
  }

  Widget _buildDateSeparator(String date) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 20),
      child: Center(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 8,
                offset: Offset(0, 2),
                spreadRadius: 0,
              ),
            ],
          ),
          child: Text(
            date,
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ),
    );
  }

  String _getLatestMessageDate() {
    if (messages.isEmpty) return '';

    // احصل على تاريخ أحدث رسالة مرئية
    // يمكنك تحسين هذا ليعتمد على الموضع الحالي في الـ scroll
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(Duration(days: 1));

    // للبساطة، سنستخدم تاريخ اليوم أو الأمس بناءً على آخر رسالة
    final latestMessage = messages.last;
    final messageDate = DateTime(
      latestMessage.timestamp.year,
      latestMessage.timestamp.month,
      latestMessage.timestamp.day,
    );

    if (messageDate == today) {
      return AppStrings.today;
    } else if (messageDate == yesterday) {
      return AppStrings.yesterday;
    } else {
      return DateHelper.formatChatTime(latestMessage.timestamp);
    }
  }

  void _clearChat() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('مسح المحادثة'),
          content: Text('هل أنت متأكد من مسح جميع الرسائل؟'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('إلغاء'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  messages.clear();
                });
                // Clear from ChatProvider
                context.read<ChatProvider>().clearChat(widget.userEmail);
                Navigator.of(context).pop();
              },
              child: Text(
                AppStrings.clear,
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.removeListener(_onScrollChanged);
    _scrollController.dispose();
    super.dispose();
  }
}

class ChatMessage {
  final String message;
  final bool isMe;
  final DateTime timestamp;

  ChatMessage({
    required this.message,
    required this.isMe,
    required this.timestamp,
  });
}

class ChatBubble extends StatelessWidget {
  final ChatMessage message;

  const ChatBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 2, horizontal: 8),
      child: Row(
        mainAxisAlignment: message.isMe
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!message.isMe) ...[
            Container(
              margin: EdgeInsets.only(bottom: 2),
              child: CircleAvatar(
                radius: 16,
                backgroundColor: Color(0xFF128C7E),
                child: Text(
                  'A', // message.senderName[0].toUpperCase(),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(width: 8),
          ],

          Flexible(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.75,
                    // إزالة minWidth لجعل الفقاعة تتكيف مع النص
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: message.isMe
                        ? LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF25D366),
                              Color(0xFF1FA855),
                              Color(0xFF20B358),
                            ],
                            stops: [0.0, 0.5, 1.0],
                          )
                        : LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Colors.white, Color(0xFFF8F9FA)],
                          ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(18),
                      topRight: Radius.circular(18),
                      bottomLeft: Radius.circular(message.isMe ? 18 : 6),
                      bottomRight: Radius.circular(message.isMe ? 6 : 18),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                        spreadRadius: 0,
                      ),
                      BoxShadow(
                        color: message.isMe
                            ? Color(0xFF25D366).withOpacity(0.12)
                            : Colors.grey.withOpacity(0.04),
                        blurRadius: 15,
                        offset: Offset(0, 4),
                        spreadRadius: -1,
                      ),
                    ],
                    border: Border.all(
                      color: message.isMe
                          ? Colors.transparent
                          : Colors.grey.withOpacity(0.08),
                      width: 0.5,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Message text
                      Text(
                        message.message,
                        style: TextStyle(
                          color: message.isMe
                              ? Colors.white
                              : Color(0xFF1C1C1E),
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                          letterSpacing: 0.1,
                        ),
                      ),

                      SizedBox(height: 4),

                      // Time and status row
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            DateHelper.formatMessageTime(message.timestamp),
                            style: TextStyle(
                              color: message.isMe
                                  ? Colors.white.withOpacity(0.8)
                                  : Colors.grey[500],
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          if (message.isMe) ...[
                            SizedBox(width: 4),
                            Icon(
                              Icons.done_all,
                              size: 14,
                              color: Colors.white.withOpacity(0.85),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),

                // Message tail with enhanced design
                Positioned(
                  bottom: 0,
                  right: message.isMe ? -1 : null,
                  left: message.isMe ? null : -1,
                  child: CustomPaint(
                    painter: MessageTailPainter(
                      isMe: message.isMe,
                      color: message.isMe
                          ? Color(0xFF20B358)
                          : Color(0xFFF8F9FA),
                    ),
                    size: Size(12, 16),
                  ),
                ),
              ],
            ),
          ),

          if (message.isMe) ...[
            SizedBox(width: 8),
            Container(
              margin: EdgeInsets.only(bottom: 2),
              child: CircleAvatar(
                radius: 16,
                backgroundColor: Colors.grey[300],
                child: Icon(Icons.person, color: Colors.grey[600], size: 20),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// Custom painter for message tail
class MessageTailPainter extends CustomPainter {
  final bool isMe;
  final Color color;

  MessageTailPainter({required this.isMe, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..strokeCap = StrokeCap.round;

    final path = Path();

    if (isMe) {
      // Right tail for sent messages - more curved and natural
      path.moveTo(0, 0);
      path.lineTo(0, size.height - 8);
      path.quadraticBezierTo(2, size.height - 4, 6, size.height - 2);
      path.quadraticBezierTo(
        size.width - 2,
        size.height,
        size.width,
        size.height,
      );
      path.lineTo(size.width, 0);
      path.close();
    } else {
      // Left tail for received messages - more curved and natural
      path.moveTo(size.width, 0);
      path.lineTo(size.width, size.height - 8);
      path.quadraticBezierTo(
        size.width - 2,
        size.height - 4,
        size.width - 6,
        size.height - 2,
      );
      path.quadraticBezierTo(2, size.height, 0, size.height);
      path.lineTo(0, 0);
      path.close();
    }

    // Add subtle shadow effect
    final shadowPaint = Paint()
      ..color = Colors.black.withOpacity(0.05)
      ..style = PaintingStyle.fill
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, 2);

    canvas.drawPath(path, shadowPaint);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
