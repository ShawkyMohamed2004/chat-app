import 'package:chat_app/features/home/logic/home_provider.dart';
import 'package:chat_app/features/chat/logic/chat_provider.dart';
import 'package:chat_app/features/settings/ui/settings_screen.dart';
import 'package:chat_app/features/groups/ui/new_group_screen.dart';
import 'package:chat_app/features/broadcast/ui/broadcast_screen.dart';
import 'package:chat_app/features/chat/ui/chat_screen.dart';
import 'package:chat_app/core/data/app_data.dart';
import 'package:chat_app/core/localization/app_strings.dart';
import 'package:chat_app/core/utils/avatar_helper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isSearching = false;
  TextEditingController searchController = TextEditingController();
  List<Map<String, dynamic>> allChats = [];
  List<Map<String, dynamic>> filteredChats = [];

  @override
  void initState() {
    super.initState();
    context.read<HomeProvider>().getUser();
    // Load user chats when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeProvider>().loadUserChats(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      appBar: AppBar(
        elevation: 1,
        backgroundColor: Color(0xFF128C7E),
        foregroundColor: Colors.white,
        title: isSearching
            ? TextField(
                controller: searchController,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: AppStrings.searchInChats,
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.white70),
                ),
                style: TextStyle(color: Colors.white),
                onChanged: (value) {
                  _filterChats(value);
                },
              )
            : Text(
                AppStrings.appName,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
        actions: [
          if (!isSearching)
            IconButton(
              onPressed: () {
                // Navigate to contacts or camera
              },
              icon: Icon(Icons.camera_alt_outlined),
            ),
          IconButton(
            onPressed: () {
              setState(() {
                if (isSearching) {
                  isSearching = false;
                  searchController.clear();
                  _filterChats('');
                } else {
                  isSearching = true;
                }
              });
            },
            icon: Icon(isSearching ? Icons.close : Icons.search),
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              switch (value) {
                case 'profile':
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ProfileScreen()),
                  );
                  break;
                case 'settings':
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SettingsScreen()),
                  );
                  break;
                case 'new_group':
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => NewGroupScreen()),
                  );
                  break;
                case 'broadcast':
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const BroadcastScreen(),
                    ),
                  );
                  break;
              }
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              PopupMenuItem<String>(
                value: 'profile',
                child: Row(
                  children: [
                    Icon(Icons.person, size: 20, color: Color(0xFF128C7E)),
                    SizedBox(width: 8),
                    Text(AppStrings.profile),
                  ],
                ),
              ),
              PopupMenuItem<String>(
                value: 'settings',
                child: Row(
                  children: [
                    Icon(Icons.settings, size: 20, color: Color(0xFF128C7E)),
                    SizedBox(width: 8),
                    Text(AppStrings.settings),
                  ],
                ),
              ),
              PopupMenuItem<String>(
                value: 'new_group',
                child: Row(
                  children: [
                    Icon(Icons.group_add, size: 20, color: Color(0xFF128C7E)),
                    SizedBox(width: 8),
                    Text(AppStrings.newGroup),
                  ],
                ),
              ),
              PopupMenuItem<String>(
                value: 'broadcast',
                child: Row(
                  children: [
                    Icon(
                      Icons.broadcast_on_personal,
                      size: 20,
                      color: Color(0xFF128C7E),
                    ),
                    SizedBox(width: 8),
                    Text(AppStrings.newBroadcast),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Consumer<HomeProvider>(
        builder: (context, value, child) {
          if (user == null) {
            return Center(child: CircularProgressIndicator());
          }
          return Column(
            children: [
              // Welcome Section - Remove this entire section

              // Recent Chats
              Expanded(child: _buildChatsList()),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showNewChatDialog(context);
        },
        backgroundColor: Color(0xFF25D366),
        child: Icon(Icons.message, color: Colors.white),
        elevation: 8,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  void _showNewChatDialog(BuildContext context) {
    final TextEditingController usernameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              Icon(Icons.person_add, color: Color(0xFF128C7E), size: 28),
              SizedBox(width: 12),
              Text(
                AppStrings.startNewChat,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: TextField(
                  controller: usernameController,
                  decoration: InputDecoration(
                    labelText: AppStrings.username,
                    prefixIcon: Icon(Icons.person, color: Color(0xFF128C7E)),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    labelText: AppStrings.email,
                    prefixIcon: Icon(Icons.email, color: Color(0xFF128C7E)),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                AppStrings.cancel,
                style: TextStyle(color: Colors.grey[600]),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (usernameController.text.isNotEmpty &&
                    emailController.text.isNotEmpty) {
                  // Add chat to provider
                  context.read<ChatProvider>().addChat(
                    usernameController.text,
                    emailController.text,
                  );

                  Navigator.of(context).pop();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChatScreen(
                        userName: usernameController.text,
                        userEmail: emailController.text,
                      ),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF128C7E),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              child: Text(
                AppStrings.startChatting,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }

  void _filterChats(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredChats = allChats;
      } else {
        filteredChats = allChats.where((chat) {
          return chat['name'].toLowerCase().contains(query.toLowerCase()) ||
              chat['lastMessage'].toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  Widget _buildChatsList() {
    // Get real chats from ChatProvider
    final chatProvider = context.watch<ChatProvider>();
    allChats = chatProvider.chats;
    final List<Map<String, dynamic>> chats = isSearching
        ? filteredChats
        : allChats;

    if (chats.isEmpty && !isSearching) {
      return Container(
        color: Colors.white,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  color: Color(0xFF25D366).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.message_outlined,
                  size: 70,
                  color: Color(0xFF25D366),
                ),
              ),
              SizedBox(height: 32),
              Text(
                AppStrings.noChatsYet,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 48),
                child: Text(
                  AppStrings.tapToStartChat,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 40),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  color: Color(0xFF25D366).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.keyboard_arrow_down,
                      size: 20,
                      color: Color(0xFF25D366),
                    ),
                    SizedBox(width: 8),
                    Text(
                      AppStrings.newChat,
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF25D366),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (chats.isEmpty && isSearching) {
      return Container(
        color: Colors.white,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.search_off,
                  size: 50,
                  color: Colors.grey[500],
                ),
              ),
              SizedBox(height: 24),
              Text(
                AppStrings.noSearchResults,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 8),
              Text(
                'جرب البحث بكلمات مختلفة',
                style: TextStyle(fontSize: 14, color: Colors.grey[500]),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: chats.length,
      itemBuilder: (context, index) {
        final chat = chats[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              bottom: BorderSide(color: Colors.grey[200]!, width: 0.5),
            ),
          ),
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            leading: Stack(
              children: [
                AvatarHelper.buildAvatar(
                  name: chat['name'],
                  radius: 28,
                  fontSize: 18,
                ),
                if (chat['isOnline'])
                  Positioned(
                    bottom: 2,
                    right: 2,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: Color(0xFF25D366),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            title: Text(
              chat['name'],
              style: TextStyle(
                fontWeight: chat['unreadCount'] > 0
                    ? FontWeight.bold
                    : FontWeight.w600,
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            subtitle: Padding(
              padding: EdgeInsets.only(top: 2),
              child: Text(
                chat['lastMessage'],
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: chat['unreadCount'] > 0
                      ? Colors.black54
                      : Colors.grey[600],
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  chat['timestamp'],
                  style: TextStyle(
                    fontSize: 12,
                    color: chat['unreadCount'] > 0
                        ? Color(0xFF25D366)
                        : Colors.grey[500],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (chat['unreadCount'] > 0) ...[
                  SizedBox(height: 6),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    constraints: BoxConstraints(minWidth: 20, minHeight: 20),
                    decoration: BoxDecoration(
                      color: Color(0xFF25D366),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      chat['unreadCount'] > 99
                          ? '99+'
                          : chat['unreadCount'].toString(),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ],
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ChatScreen(
                    userName: chat['name'],
                    userEmail: chat['email'],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}

// Temporary ProfileScreen widget to solve import issues
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text(
          'Profile',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFF128C7E),
        foregroundColor: Colors.white,
        elevation: 1,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundColor: Color(0xFF128C7E),
              child: Icon(Icons.person, size: 80, color: Colors.white),
            ),
            SizedBox(height: 20),
            Text(
              'Profile Screen',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF128C7E),
              ),
            ),
            SizedBox(height: 10),
            Text(
              'This is a temporary profile screen',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF128C7E),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}
