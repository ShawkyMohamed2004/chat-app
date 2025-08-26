import 'package:chat_app/core/style/themes.dart';
import 'package:chat_app/features/home/logic/home_provider.dart';
import 'package:chat_app/features/chat/logic/chat_provider.dart';
import 'package:chat_app/core/providers/language_provider.dart';
import 'package:chat_app/features/home/ui/home_screen.dart';
import 'package:chat_app/features/login/ui/login_screen.dart';
import 'package:chat_app/firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print(FirebaseAuth.instance.currentUser?.uid);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => HomeProvider()),
        ChangeNotifierProvider(create: (context) => ChatProvider()),
        ChangeNotifierProvider(create: (context) => LanguageProvider()),
      ],
      child: AppInitializer(),
    );
  }
}

class AppInitializer extends StatefulWidget {
  @override
  _AppInitializerState createState() => _AppInitializerState();
}

class _AppInitializerState extends State<AppInitializer> {
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Load saved language preference
    final languageProvider = Provider.of<LanguageProvider>(
      context,
      listen: false,
    );
    await languageProvider.loadLanguage();

    setState(() {
      _isInitialized = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return MaterialApp(
        home: Scaffold(body: Center(child: CircularProgressIndicator())),
      );
    }

    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return MaterialApp(
          title: 'Bingo Chat',
          theme: AppThemes.lightTheme,
          locale: languageProvider.isArabic
              ? Locale('ar', 'SA')
              : Locale('en', 'US'),
          home: FirebaseAuth.instance.currentUser?.uid != null
              ? HomeScreen()
              : LoginScreen(),
        );
      },
    );
  }
}
