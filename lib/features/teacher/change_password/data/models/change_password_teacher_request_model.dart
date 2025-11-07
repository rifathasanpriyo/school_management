import 'dart:convert';


String changePasswordTeacherRequestModelToJson(ChangePasswordTeacherRequestModel data) =>
    json.encode(data.toJson());

class ChangePasswordTeacherRequestModel {
  final String oldPassword;
  final String newPassword;

  ChangePasswordTeacherRequestModel({required this.oldPassword, required this.newPassword});

  Map<String, dynamic> toJson() => {
    "old_password": oldPassword.trim(),
    "new_password": newPassword.trim(),
  };
}