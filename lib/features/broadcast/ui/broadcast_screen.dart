import 'package:chat_app/core/localization/app_strings.dart';
import 'package:chat_app/features/chat/logic/chat_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BroadcastScreen extends StatefulWidget {
  const BroadcastScreen({super.key});

  @override
  State<BroadcastScreen> createState() => _BroadcastScreenState();
}

class _BroadcastScreenState extends State<BroadcastScreen> {
  final TextEditingController _messageController = TextEditingController();
  List<String> selectedContacts = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text(
          AppStrings.newBroadcast,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xFF128C7E),
        foregroundColor: Colors.white,
        elevation: 1,
        actions: [
          TextButton(
            onPressed: _sendBroadcast,
            child: Text(
              AppStrings.send,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Recipients Section
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              border: Border(bottom: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.people, color: Colors.grey[600]),
                    SizedBox(width: 8),
                    Text(
                      AppStrings.recipients,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[700],
                      ),
                    ),
                    Spacer(),
                    TextButton.icon(
                      onPressed: _showAddContactsDialog,
                      icon: Icon(
                        Icons.person_add,
                        size: 20,
                        color: Color(0xFF128C7E),
                      ),
                      label: Text(
                        AppStrings.addRecipients,
                        style: TextStyle(color: Color(0xFF128C7E)),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                if (selectedContacts.isEmpty)
                  Text(
                    AppStrings.noRecipientsSelected,
                    style: TextStyle(color: Colors.grey[600]),
                  )
                else
                  Container(
                    height: 100,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: selectedContacts.length,
                      itemBuilder: (context, index) {
                        final contact = selectedContacts[index];
                        return Container(
                          margin: EdgeInsets.only(right: 8),
                          child: Column(
                            children: [
                              Stack(
                                children: [
                                  CircleAvatar(
                                    radius: 25,
                                    backgroundColor: Color(0xFF128C7E),
                                    child: Text(
                                      contact[0].toUpperCase(),
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                  Positioned(
                                    top: -5,
                                    right: -5,
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          selectedContacts.removeAt(index);
                                        });
                                      },
                                      child: CircleAvatar(
                                        radius: 10,
                                        backgroundColor: Colors.red,
                                        child: Icon(
                                          Icons.close,
                                          size: 14,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 4),
                              Text(
                                contact.length > 10
                                    ? '${contact.substring(0, 10)}...'
                                    : contact,
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),

          // Message Input Section
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.message,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: AppStrings.writeMessage,
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF128C7E)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFF128C7E),
                            width: 2,
                          ),
                        ),
                        alignLabelWithHint: true,
                      ),
                      maxLines: null,
                      expands: true,
                      textAlignVertical: TextAlignVertical.top,
                    ),
                  ),
                  SizedBox(height: 16),

                  // Options Row
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          // TODO: Add image attachment
                        },
                        icon: Icon(Icons.image, color: Color(0xFF128C7E)),
                        tooltip: AppStrings.image,
                      ),
                      IconButton(
                        onPressed: () {
                          // TODO: Add file attachment
                        },
                        icon: Icon(Icons.attach_file, color: Color(0xFF128C7E)),
                        tooltip: AppStrings.file,
                      ),
                      IconButton(
                        onPressed: () {
                          // TODO: Add emoji
                        },
                        icon: Icon(
                          Icons.emoji_emotions,
                          color: Color(0xFF128C7E),
                        ),
                      ),
                      Spacer(),
                      Text(
                        '${_messageController.text.length}/1000',
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddContactsDialog() {
    final TextEditingController emailController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(AppStrings.addRecipient),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: AppStrings.email,
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 16),
              Text(
                AppStrings.selectFromContacts,
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 8),
              Container(
                height: 150,
                width: double.maxFinite,
                child: Consumer<ChatProvider>(
                  builder: (context, chatProvider, child) {
                    final chats = chatProvider.chats;

                    if (chats.isEmpty) {
                      return Center(
                        child: Text(
                          AppStrings.isArabic
                              ? 'لا توجد محادثات متاحة'
                              : 'No chats available',
                          style: TextStyle(color: Colors.grey),
                        ),
                      );
                    }

                    return ListView.builder(
                      shrinkWrap: true,
                      itemCount: chats.length,
                      itemBuilder: (context, index) {
                        final chat = chats[index];
                        final userName = chat['name'] ?? AppStrings.defaultUser;
                        final userEmail = chat['email'] ?? '';

                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Color(0xFF128C7E),
                            child: Text(
                              userName.isNotEmpty
                                  ? userName[0].toUpperCase()
                                  : 'U',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                          title: Text(userName),
                          subtitle: Text(userEmail),
                          onTap: () {
                            if (!selectedContacts.contains(userName)) {
                              setState(() {
                                selectedContacts.add(userName);
                              });
                            }
                            Navigator.of(context).pop();
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(AppStrings.cancel),
            ),
            ElevatedButton(
              onPressed: () {
                if (emailController.text.isNotEmpty) {
                  if (!selectedContacts.contains(emailController.text)) {
                    setState(() {
                      selectedContacts.add(emailController.text);
                    });
                  }
                  Navigator.of(context).pop();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF128C7E),
                foregroundColor: Colors.white,
              ),
              child: Text(AppStrings.addRecipients),
            ),
          ],
        );
      },
    );
  }

  void _sendBroadcast() {
    if (_messageController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppStrings.pleaseWriteMessage),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (selectedContacts.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppStrings.pleaseSelectRecipients),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Show loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(color: Color(0xFF128C7E)),
              SizedBox(width: 16),
              Text(AppStrings.sendingMessage),
            ],
          ),
        );
      },
    );

    // Simulate sending broadcast
    Future.delayed(Duration(seconds: 2), () {
      Navigator.of(context).pop(); // Close loading dialog

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${AppStrings.messageSentTo} ${selectedContacts.length} ${AppStrings.recipients_}',
          ),
          backgroundColor: Color(0xFF25D366),
        ),
      );

      Navigator.of(context).pop(); // Go back to home
    });
  }
}
