import 'package:chat_app/core/data/app_data.dart';
import 'package:chat_app/core/data/models/user_model.dart';
import 'package:chat_app/features/chat/logic/chat_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeProvider extends ChangeNotifier {
  Future<void> getUser() async {
    final userId = FirebaseAuth.instance.currentUser?.uid ?? '';
    final result = await FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .get();

    final data = result.data();
    if (data != null) user = UserModel.fromMap(data);
    notifyListeners();
  }

  // Load user chats after login
  Future<void> loadUserChats(BuildContext context) async {
    final chatProvider = Provider.of<ChatProvider>(context, listen: false);
    await chatProvider.loadUserChats();
  }
}
