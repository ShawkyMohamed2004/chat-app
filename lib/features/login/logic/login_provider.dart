import 'package:chat_app/core/data/app_data.dart';
import 'package:chat_app/features/home/ui/home_screen.dart';
import 'package:chat_app/features/chat/logic/chat_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class LoginProvider extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;
  void login(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;
    isLoading = true;
    notifyListeners();
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );

      // Load user chats after successful login
      final chatProvider = Provider.of<ChatProvider>(context, listen: false);
      await chatProvider.loadUserChats();

      print(user?.name);
      Fluttertoast.showToast(msg: 'Login Successfully');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    } on FirebaseAuthException catch (e) {
      print(e.message);
      Fluttertoast.showToast(msg: e.message ?? 'An error occurred');
    }
    isLoading = false;
    notifyListeners();
  }
}
