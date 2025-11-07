import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:polytech/app/route/app_routes.dart';
import 'package:polytech/core/constants/app_colors.dart';
import 'package:polytech/core/constants/app_sizes.dart';

import '../../../../../core/widgets/app_bar.dart';

class SettingStudentPage extends StatelessWidget {
  const SettingStudentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(showBack: false, title: "সেটিংস"),
      body: Center(
        child: Column(
          children: [
            InkWell(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.studentChangePasswordPage,
                );
              },
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.all(16.0),
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [AppColors.appShadow],
                ),
                child: Row(
                  children: [
                    Icon(HugeIcons.strokeRoundedCircleLock02, size: 24),
                    const SizedBox(width: AppSizes.insidePadding),
                    Text("পাসওয়ার্ড পরিবর্তন", textAlign: TextAlign.start),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
