import 'package:chat_app/core/localization/app_strings.dart';
import 'package:chat_app/features/update_profile/logic/update_profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UpdateProfileScreen extends StatelessWidget {
  const UpdateProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => UpdateProfileProvider(),
      builder: (context, child) {
        final provider = context.read<UpdateProfileProvider>();
        return Scaffold(
          backgroundColor: Color(0xFFF5F5F5),
          appBar: AppBar(
            title: Text(
              AppStrings.isArabic ? 'تحديث البروفايل' : 'Update Profile',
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
          body: SingleChildScrollView(
            child: Column(
              children: [
                // Header Section with Avatar
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xFF128C7E),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  padding: EdgeInsets.only(bottom: 30),
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      // Avatar Section
                      Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 4),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 10,
                                  offset: Offset(0, 5),
                                ),
                              ],
                            ),
                            child: CircleAvatar(
                              radius: 60,
                              backgroundColor: Color(0xFF25D366),
                              child: Icon(
                                Icons.person,
                                size: 60,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Positioned(
                            right: 0,
                            bottom: 5,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Color(0xFF25D366),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 3,
                                ),
                              ),
                              child: IconButton(
                                icon: Icon(
                                  Icons.camera_alt,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                onPressed: () {
                                  // Add camera functionality here
                                },
                                padding: EdgeInsets.all(8),
                                constraints: BoxConstraints(),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      Text(
                        AppStrings.isArabic
                            ? 'تحديث البيانات الشخصية'
                            : 'Update Personal Information',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                // Form Section
                Padding(
                  padding: EdgeInsets.all(24),
                  child: Form(
                    key: provider.formKey,
                    child: Column(
                      children: [
                        // Name Field
                        _buildFieldContainer(
                          child: TextFormField(
                            controller: provider.nameController,
                            decoration: InputDecoration(
                              hintText: AppStrings.isArabic ? 'الاسم' : 'Name',
                              prefixIcon: Icon(
                                Icons.person_outline,
                                color: Color(0xFF128C7E),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide.none,
                              ),
                              filled: true,
                              fillColor: Colors.grey[50],
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 18,
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppStrings.isArabic
                                    ? 'يرجى إدخال الاسم'
                                    : 'Please enter your name';
                              }
                              return null;
                            },
                          ),
                        ),

                        SizedBox(height: 20),

                        // Phone Field
                        _buildFieldContainer(
                          child: TextFormField(
                            controller: provider.phoneController,
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                              hintText: AppStrings.isArabic
                                  ? 'رقم الهاتف'
                                  : 'Phone Number',
                              prefixIcon: Icon(
                                Icons.phone_outlined,
                                color: Color(0xFF128C7E),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide.none,
                              ),
                              filled: true,
                              fillColor: Colors.grey[50],
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 18,
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppStrings.isArabic
                                    ? 'يرجى إدخال رقم الهاتف'
                                    : 'Please enter your phone number';
                              }
                              return null;
                            },
                          ),
                        ),

                        SizedBox(height: 20),

                        // Age Field
                        _buildFieldContainer(
                          child: TextFormField(
                            controller: provider.ageController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              hintText: AppStrings.isArabic ? 'العمر' : 'Age',
                              prefixIcon: Icon(
                                Icons.cake_outlined,
                                color: Color(0xFF128C7E),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide.none,
                              ),
                              filled: true,
                              fillColor: Colors.grey[50],
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 18,
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppStrings.isArabic
                                    ? 'يرجى إدخال العمر'
                                    : 'Please enter your age';
                              }
                              return null;
                            },
                          ),
                        ),

                        SizedBox(height: 40),

                        // Update Button
                        Consumer<UpdateProfileProvider>(
                          builder: (context, _, _) {
                            if (provider.isLoading) {
                              return Container(
                                height: 55,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Color(0xFF128C7E).withOpacity(0.7),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Center(
                                  child: CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                ),
                              );
                            }
                            return Container(
                              width: double.infinity,
                              height: 55,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xFF128C7E),
                                    Color(0xFF25D366),
                                  ],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                ),
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0xFF128C7E).withOpacity(0.3),
                                    blurRadius: 10,
                                    offset: Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(15),
                                  onTap: () {
                                    provider.updateProfile(context);
                                  },
                                  child: Center(
                                    child: Text(
                                      AppStrings.isArabic
                                          ? 'تحديث البيانات'
                                          : 'Update Profile',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),

                        SizedBox(height: 20),

                        // Info Text
                        Text(
                          AppStrings.isArabic
                              ? 'سيتم حفظ التغييرات في بروفايلك الشخصي'
                              : 'Changes will be saved to your personal profile',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                          textAlign: TextAlign.center,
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

  Widget _buildFieldContainer({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }
}
