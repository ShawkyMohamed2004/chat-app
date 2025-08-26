import 'package:chat_app/core/localization/app_strings.dart';
import 'package:flutter/material.dart';

class NewGroupScreen extends StatefulWidget {
  const NewGroupScreen({super.key});

  @override
  State<NewGroupScreen> createState() => _NewGroupScreenState();
}

class _NewGroupScreenState extends State<NewGroupScreen> {
  final TextEditingController _groupNameController = TextEditingController();
  final TextEditingController _groupDescriptionController =
      TextEditingController();
  List<String> selectedMembers = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text(
          AppStrings.newGroup,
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
            onPressed: _createGroup,
            child: Text(
              AppStrings.createGroup,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
      body: Container(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Group Image
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.grey[300],
                      child: Icon(
                        Icons.group,
                        size: 50,
                        color: Colors.grey[600],
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: Color(0xFF25D366),
                        child: IconButton(
                          onPressed: () {
                            // TODO: Add image picker functionality
                          },
                          icon: Icon(
                            Icons.camera_alt,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 32),

              // Group Name
              TextField(
                controller: _groupNameController,
                decoration: InputDecoration(
                  labelText: AppStrings.groupName,
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.group),
                ),
              ),
              SizedBox(height: 16),

              // Group Description
              TextField(
                controller: _groupDescriptionController,
                decoration: InputDecoration(
                  labelText: AppStrings.groupDescription,
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.description),
                ),
                maxLines: 3,
              ),
              SizedBox(height: 24),

              // Members Section
              Text(
                AppStrings.members,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),

              // Add Members Button
              Container(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _showAddMembersDialog,
                  icon: Icon(Icons.person_add, color: Color(0xFF128C7E)),
                  label: Text(AppStrings.addMembers),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Color(0xFF128C7E),
                    side: BorderSide(color: Color(0xFF128C7E)),
                    padding: EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),

              // Selected Members List
              if (selectedMembers.isNotEmpty) ...[
                SizedBox(height: 16),
                Text(
                  '${AppStrings.selectedMembers} (${selectedMembers.length})',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 8),
                Expanded(
                  child: ListView.builder(
                    itemCount: selectedMembers.length,
                    itemBuilder: (context, index) {
                      final member = selectedMembers[index];
                      return ListTile(
                        leading: CircleAvatar(
                          child: Text(member[0].toUpperCase()),
                        ),
                        title: Text(member),
                        trailing: IconButton(
                          onPressed: () {
                            setState(() {
                              selectedMembers.removeAt(index);
                            });
                          },
                          icon: Icon(Icons.remove_circle, color: Colors.red),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _showAddMembersDialog() {
    final TextEditingController emailController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('إضافة عضو'),
          content: TextField(
            controller: emailController,
            decoration: InputDecoration(
              labelText: 'البريد الإلكتروني',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.emailAddress,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                if (emailController.text.isNotEmpty) {
                  setState(() {
                    if (!selectedMembers.contains(emailController.text)) {
                      selectedMembers.add(emailController.text);
                    }
                  });
                  Navigator.of(context).pop();
                }
              },
              child: Text(AppStrings.addRecipients),
            ),
          ],
        );
      },
    );
  }

  void _createGroup() {
    if (_groupNameController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('يرجى إدخال اسم المجموعة')));
      return;
    }

    if (selectedMembers.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('يرجى إضافة عضو واحد على الأقل')));
      return;
    }

    // TODO: Implement group creation logic
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('جاري إنشاء المجموعة...')));

    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _groupNameController.dispose();
    _groupDescriptionController.dispose();
    super.dispose();
  }
}
