import 'package:flutter/material.dart';

import 'package:polytech/core/constants/app_icons.dart';
import 'package:polytech/core/constants/app_values.dart';
import 'package:polytech/core/widgets/app_image_view.dart';

import '../../app/route/app_routes.dart';
import '../constants/app_colors.dart';
import '../constants/app_images.dart';
import '../local_database/auth_db.dart';
import 'app_adaptive_alert_dialog.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final double height;
  final bool showBack;
  final String value;
  final String? title;
  final String? imageUrl;

  const CustomAppBar({
    super.key,
    this.height = 70,
    this.showBack = true,
    this.value = '',
    this.title,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppColors.primary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      centerTitle: true,
      leading: showBack
          ? IconButton(
              icon: const Icon(AppIcons.arrowBack, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            )
          : null,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          imageUrl != null
              ? AppCachedNetworkImage(
                  url: imageUrl ?? '',
                  height: 30,
                  width: 30,
                )
              : title != null
              ? const SizedBox.shrink()
              : Image.asset(AppImages.logo, height: 30, width: 30),
          const SizedBox(width: 4),
          Text(
            title ?? AppValues.appName,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),

      actions: [
        // Add invisible widget with same width as leading to balance
        if (showBack) const SizedBox(width: kToolbarHeight),
        value == ''
            ? SizedBox.shrink()
            : IconButton(
                onPressed: () {
                  appAdaptiveDialog(
                    context: context,
                    message: "Are you sure to logout?",
                    title: "Logout",
                    actions: [
                      AdaptiveDialogAction(
                        text: "Cancel",
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                      AdaptiveDialogAction(
                        text: "Logout",
                        isDestructive: true,
                        onPressed: () {
                          AuthLocalDB.removeToken();
                          Navigator.of(context).pushNamedAndRemoveUntil(
                            AppRoutes.roleSelectionPage,
                            (p) => false,
                          );
                        },
                      ),
                    ],
                  );
                },
                icon: Icon(AppIcons.logout, color: Colors.white),
              ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
