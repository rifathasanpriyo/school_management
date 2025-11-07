import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:polytech/core/constants/app_sizes.dart';
import 'package:polytech/features/teacher/change_password/presentation/bloc/change_password_teacher_bloc.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/widgets/app_adaptive_alert_dialog.dart';
import '../../../../../core/widgets/app_bar.dart';
import '../../../../../core/widgets/app_input_widgets.dart';
import '../../../../../core/widgets/app_snackbar.dart';
import '../../data/models/change_password_teacher_request_model.dart';

class TeacherChangePasswordPage extends StatefulWidget {
  const TeacherChangePasswordPage({super.key});

  @override
  State<TeacherChangePasswordPage> createState() =>
      _TeacherChangePasswordPageState();
}

class _TeacherChangePasswordPageState extends State<TeacherChangePasswordPage> {
  final changePasswordFormKey = GlobalKey<FormState>();

  final TextEditingController currentPassword = TextEditingController();
  final TextEditingController newPassword = TextEditingController();
  final ValueNotifier<bool> isObscureCurrentPassword = ValueNotifier<bool>(
    true,
  );
  final ValueNotifier<bool> isObscureNewPassword = ValueNotifier<bool>(true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(showBack: true, title: "পাসওয়ার্ড পরিবর্তন"),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        child:
            BlocListener<ChangePasswordTeacherBloc, ChangePasswordTeacherState>(
              listener: (context, state) {
                if (state is ChangePasswordTeacherLoading) {
                  AppBottomSheets.showLoading(
                    context,
                    message: "Please wait...",
                  );
                } else if (state is ChangePasswordTeacherSuccess) {
                  AppBottomSheets.hide(context);
                  Navigator.pop(context);
                  AppBottomSheets.showSuccess(
                    context,
                    message: "Password changed successfully",
                  );
                } else if (state is ChangePasswordTeacherError) {
                  AppBottomSheets.hide(context);
                  appAdaptiveDialog(
                    context: context,
                    message: state.errorMessage,
                  );
                }
              },
              child: Form(
                key: changePasswordFormKey,
                child: Column(
                  children: [
                    Image.asset(
                      'assets/images/change_password.png',
                      height: 200,
                    ),
                    const SizedBox(height: AppSizes.bodyPadding),
                    ValueListenableBuilder(
                      valueListenable: isObscureCurrentPassword,
                      builder: (context, value, child) {
                        return AppTextField(
                          hintText: "বর্তমান পাসওয়ার্ড",
                          controller: currentPassword,
                          obscureText: value,

                          prefixIcon: Icon(
                            HugeIcons.strokeRoundedKey01,
                            color: AppColors.primary.withAlpha(70),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              value ? AppIcons.view : AppIcons.viewOff,
                            ),
                            onPressed: () {
                              isObscureCurrentPassword.value = !value;
                            },
                          ),
                          validator: (p0) =>
                              p0!.isEmpty ? "বর্তমান পাসওয়ার্ড লিখুন" : null,
                        );
                      },
                    ),
                    ValueListenableBuilder(
                      valueListenable: isObscureNewPassword,
                      builder: (context, value, child) {
                        return AppTextField(
                          hintText: "নতুন পাসওয়ার্ড",
                          controller: newPassword,
                          obscureText: value,

                          prefixIcon: Icon(
                            HugeIcons.strokeRoundedKey01,
                            color: AppColors.primary.withAlpha(70),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              value ? AppIcons.view : AppIcons.viewOff,
                            ),
                            onPressed: () {
                              isObscureNewPassword.value = !value;
                            },
                          ),
                          validator: (p0) =>
                              p0!.isEmpty ? "নতুন পাসওয়ার্ড লিখুন" : null,
                        );
                      },
                    ),
                    const SizedBox(height: AppSizes.bodyPadding * 2),
                    SizedBox(
                      width: 140,
                      height: 40,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.blue,
                        ),
                        onPressed: () {
                          if (changePasswordFormKey.currentState!.validate()) {
                            context.read<ChangePasswordTeacherBloc>().add(
                              ChangePasswordEventTeacher(
                                ChangePasswordTeacherRequestModel(
                                  oldPassword: currentPassword.text,
                                  newPassword: newPassword.text,
                                ),
                              ),
                            );
                          }
                        },
                        child: const Text("পরিবর্তন করুন"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
      ),
    );
  }
}
