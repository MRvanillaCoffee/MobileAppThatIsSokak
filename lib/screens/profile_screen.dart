import '../constants/app_text_styles.dart';
import '../constants/app_colors.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //profileSection
            Center(child: Text('Profile Page', style: AppTextStyles.heading1)),
            const SizedBox(height: 20),
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 70,
                    backgroundColor: AppColors.accent,
                    backgroundImage: AssetImage('assets/images/pfp.jpg'),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(
                        Icons.edit,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            //Account Settings
            const SizedBox(height: 70),
            Text('Account Settings', style: AppTextStyles.heading1),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.bgSecondary,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    ListTile(
                      leading: const Icon(Icons.lock, color: AppColors.info),
                      title: Text(
                        'Change Password',
                        style: AppTextStyles.heading2,
                      ),
                      subtitle: Text(
                        'Update your password',
                        style: AppTextStyles.heading3,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.info,
                      ),
                    ),
                    const Divider(
                      height: 1,
                      indent: 16,
                      endIndent: 16,
                      color: AppColors.accent,
                    ),
                    ListTile(
                      leading: const Icon(
                        Icons.notifications,
                        color: AppColors.info,
                      ),
                      title: Text(
                        'Notifications',
                        style: AppTextStyles.heading2,
                      ),
                      subtitle: Text(
                        'Manage your notifications',
                        style: AppTextStyles.heading3,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.info,
                      ),
                    ),
                    const Divider(
                      height: 1,
                      indent: 16,
                      endIndent: 16,
                      color: AppColors.accent,
                    ),
                    ListTile(
                      leading: const Icon(Icons.logout, color: AppColors.info),
                      title: Text('Log Out', style: AppTextStyles.heading2),
                      subtitle: Text(
                        'Sign out of your account',
                        style: AppTextStyles.heading3,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.info,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
            Text('Preferences', style: AppTextStyles.heading1),
            const SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.bgSecondary,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    ListTile(
                      leading: const Icon(
                        Icons.dark_mode,
                        color: AppColors.info,
                      ),
                      title: Text('Dark Mode', style: AppTextStyles.heading2),
                      subtitle: Text(
                        'Toggle app theme',
                        style: AppTextStyles.heading3,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.info,
                      ),
                    ),
                    const Divider(
                      height: 1,
                      indent: 16,
                      endIndent: 16,
                      color: AppColors.accent,
                    ),
                    ListTile(
                      leading: const Icon(
                        Icons.language,
                        color: AppColors.info,
                      ),
                      title: Text('Language', style: AppTextStyles.heading2),
                      subtitle: Text(
                        'Change app language',
                        style: AppTextStyles.heading3,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.info,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
