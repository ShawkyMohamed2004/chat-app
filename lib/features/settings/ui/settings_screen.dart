import 'package:chat_app/core/localization/app_strings.dart';
import 'package:chat_app/core/providers/language_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:chat_app/features/login/ui/login_screen.dart';
import 'package:chat_app/features/home/ui/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final languageProvider = context.watch<LanguageProvider>();
    final selectedLanguage = languageProvider.isArabic ? 'ar' : 'en';
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text(
          AppStrings.settings,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xFF128C7E),
        foregroundColor: Colors.white,
        elevation: 1,
      ),
      body: Container(
        color: Colors.white,
        child: ListView(
          children: [
            ListTile(
              leading: Icon(Icons.person, color: Color(0xFF128C7E)),
              title: Text(AppStrings.profile),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey[600],
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfileScreen()),
                );
              },
            ),
            Divider(height: 0.5, color: Colors.grey[200]),
            ListTile(
              leading: Icon(Icons.language, color: Color(0xFF128C7E)),
              title: Text(AppStrings.language),
              subtitle: Text(
                selectedLanguage == 'ar'
                    ? AppStrings.arabic
                    : AppStrings.english,
              ),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey[600],
              ),
              onTap: () {
                _showLanguageDialog();
              },
            ),
            Divider(height: 0.5, color: Colors.grey[200]),
            ListTile(
              leading: Icon(Icons.notifications, color: Color(0xFF128C7E)),
              title: Text(AppStrings.notifications),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey[600],
              ),
              onTap: () {
                // TODO: Navigate to notifications settings
              },
            ),
            Divider(height: 0.5, color: Colors.grey[200]),
            ListTile(
              leading: Icon(Icons.privacy_tip, color: Color(0xFF128C7E)),
              title: Text(AppStrings.privacy),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey[600],
              ),
              onTap: () {
                // TODO: Navigate to privacy settings
              },
            ),
            Divider(height: 0.5, color: Colors.grey[200]),
            ListTile(
              leading: Icon(Icons.help, color: Color(0xFF128C7E)),
              title: Text(AppStrings.help),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey[600],
              ),
              onTap: () {
                // TODO: Navigate to help screen
              },
            ),
            Divider(height: 0.5, color: Colors.grey[200]),
            ListTile(
              leading: Icon(Icons.info, color: Color(0xFF128C7E)),
              title: Text(AppStrings.about),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey[600],
              ),
              onTap: () {
                _showAboutDialog();
              },
            ),
            Divider(height: 0.5, color: Colors.grey[200]),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red),
              title: Text(
                AppStrings.logout,
                style: TextStyle(color: Colors.red),
              ),
              onTap: () {
                _showLogoutDialog();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Consumer<LanguageProvider>(
          builder: (context, provider, child) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              backgroundColor: Colors.white,
              title: Text(
                AppStrings.selectLanguage,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF128C7E),
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    title: Text(AppStrings.arabic),
                    leading: Radio<bool>(
                      value: true,
                      groupValue: provider.isArabic,
                      activeColor: Color(0xFF25D366),
                      onChanged: (bool? value) {
                        if (value != null) {
                          provider.setLanguage(value);
                          Navigator.of(context).pop();
                        }
                      },
                    ),
                  ),
                  ListTile(
                    title: Text(AppStrings.english),
                    leading: Radio<bool>(
                      value: false,
                      groupValue: provider.isArabic,
                      activeColor: Color(0xFF25D366),
                      onChanged: (bool? value) {
                        if (value != null) {
                          provider.setLanguage(value);
                          Navigator.of(context).pop();
                        }
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showAboutDialog() {
    showAboutDialog(
      context: context,
      applicationName: AppStrings.appName,
      applicationVersion: '1.0.0',
      applicationIcon: Icon(Icons.chat, size: 50),
      children: [
        Text(
          AppStrings.isArabic
              ? 'تطبيق محادثة متقدم يتيح لك التواصل مع الأصدقاء والعائلة بسهولة.'
              : 'An advanced chat application that allows you to communicate with friends and family easily.',
        ),
        SizedBox(height: 16),
        Text(
          AppStrings.isArabic
              ? 'تم تطويره بواسطة Flutter و Firebase.'
              : 'Developed with Flutter and Firebase.',
        ),
      ],
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: Colors.white,
          title: Text(
            AppStrings.logout,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
          ),
          content: Text(
            AppStrings.isArabic
                ? 'هل أنت متأكد من تسجيل الخروج؟'
                : 'Are you sure you want to logout?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                AppStrings.cancel,
                style: TextStyle(color: Colors.grey),
              ),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(context).pop();
                await FirebaseAuth.instance.signOut();
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                  (Route<dynamic> route) => false,
                );
              },
              child: Text(
                AppStrings.logout,
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}
