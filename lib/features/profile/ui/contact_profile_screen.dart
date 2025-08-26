import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chat_app/core/localization/app_strings.dart';
import 'package:chat_app/core/providers/language_provider.dart';

class ContactProfileScreen extends StatelessWidget {
  final String userName;
  final String userEmail;

  const ContactProfileScreen({
    Key? key,
    required this.userName,
    required this.userEmail,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        final isArabic = languageProvider.isArabic;

        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF128C7E), Color(0xFF25D366)],
              ),
            ),
            child: Column(
              children: [
                // App Bar
                SafeArea(
                  bottom: false,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                        Expanded(
                          child: Text(
                            AppStrings.contactInfo,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.more_vert, color: Colors.white),
                          onPressed: () {
                            // TODO: Show more options
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                // Profile Section
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(24),
                  child: Column(
                    children: [
                      // Profile Picture
                      CircleAvatar(
                        radius: 80,
                        backgroundColor: Colors.white.withOpacity(0.2),
                        child: CircleAvatar(
                          radius: 75,
                          backgroundColor: Colors.white,
                          child: Text(
                            userName.isNotEmpty
                                ? userName[0].toUpperCase()
                                : '?',
                            style: TextStyle(
                              fontSize: 60,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF128C7E),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20),

                      // User Name
                      Text(
                        userName,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      SizedBox(height: 8),

                      // User Email
                      Text(
                        userEmail,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),

                      SizedBox(height: 12),

                      // Last Seen (with better visibility)
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xFF25D366).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Text(
                          AppStrings.onlineNow,
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF25D366),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Action Buttons Section
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                      ),
                    ),
                    child: Column(
                      children: [
                        // Action Buttons
                        Container(
                          padding: EdgeInsets.all(20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              // Call Button
                              _buildActionButton(
                                icon: Icons.call,
                                label: AppStrings.call,
                                color: Color(0xFF128C7E),
                                onTap: () {
                                  // TODO: Make call
                                },
                              ),

                              // Video Call Button
                              _buildActionButton(
                                icon: Icons.videocam,
                                label: AppStrings.videoCall,
                                color: Color(0xFF128C7E),
                                onTap: () {
                                  // TODO: Make video call
                                },
                              ),

                              // Message Button
                              _buildActionButton(
                                icon: Icons.message,
                                label: AppStrings.message,
                                color: Color(0xFF128C7E),
                                onTap: () {
                                  Navigator.pop(context);
                                },
                              ),
                            ],
                          ),
                        ),

                        Divider(height: 1),

                        // Options List
                        Expanded(
                          child: ListView(
                            children: [
                              _buildOptionTile(
                                icon: Icons.photo,
                                title: AppStrings.mediaLinks,
                                subtitle: isArabic
                                    ? "الصور والفيديوهات"
                                    : "Photos and videos",
                                onTap: () {
                                  // TODO: View media
                                },
                              ),

                              _buildOptionTile(
                                icon: Icons.notifications_off,
                                title: AppStrings.muteNotificationsTitle,
                                subtitle: AppStrings.muteNotifications,
                                onTap: () {
                                  // TODO: Mute notifications
                                },
                              ),

                              _buildOptionTile(
                                icon: Icons.wallpaper,
                                title: AppStrings.chatWallpaper,
                                subtitle: isArabic
                                    ? "تخصيص المحادثة"
                                    : "Customize chat",
                                onTap: () {
                                  // TODO: Change wallpaper
                                },
                              ),

                              _buildOptionTile(
                                icon: Icons.block,
                                title: AppStrings.blockUser,
                                subtitle: isArabic
                                    ? "حظر جهة الاتصال"
                                    : "Block contact",
                                textColor: Colors.red,
                                onTap: () {
                                  // TODO: Block user
                                },
                              ),

                              _buildOptionTile(
                                icon: Icons.thumb_down,
                                title: isArabic
                                    ? "الإبلاغ عن المستخدم"
                                    : "Report user",
                                subtitle: isArabic
                                    ? "الإبلاغ عن جهة الاتصال"
                                    : "Report contact",
                                textColor: Colors.red,
                                onTap: () {
                                  // TODO: Report user
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[700],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    Color? textColor,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: (textColor ?? Color(0xFF128C7E)).withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: textColor ?? Color(0xFF128C7E), size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: textColor ?? Colors.black87,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: Colors.grey[400],
      ),
    );
  }
}
