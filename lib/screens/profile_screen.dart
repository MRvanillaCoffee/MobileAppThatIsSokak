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
        children: [
          Text('Profile Page', style: AppTextStyles.heading1),
          const SizedBox(height: 20),
          CircleAvatar(
            radius: 50,
            backgroundColor: AppColors.accent,
            backgroundImage: AssetImage('assets/images/pfp.jpg'),
          ),
        ],
      ),
    );
    ;
  }
}
