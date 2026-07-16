import '../constants/app_text_styles.dart';
import '../constants/app_colors.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //profileSection
          Center(
            child: Text('Profile Page', style: AppTextStyles.heading1),
          ),
          const SizedBox(height: 20),
          Center(
            child: CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.accent,
              backgroundImage: AssetImage('assets/images/pfp.jpg'),
            ),
          ),
          
          //Account Settings
          const SizedBox(height: 20),
          Text('Account Settings', style: AppTextStyles.heading1),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.bgSecondary,
              borderRadius: BorderRadius.all(Radius.circular(10)),
            
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children:[
                ListTile(
                  leading: const Icon(Icons.lock, color: AppColors.info),
                  title: Text('Change Password', style: AppTextStyles.heading2),
                  subtitle: Text('Update your password', style: AppTextStyles.heading3),
                  trailing: const Icon(Icons.arrow_forward_ios, color: AppColors.info),
                )
              ]
            )
          )
        ],
      ),
    );
    ;
  }
}
