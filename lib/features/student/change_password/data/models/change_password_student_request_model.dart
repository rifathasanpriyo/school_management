

import 'dart:convert';

String changePasswordStudentRequestModelToJson(ChangePasswordStudentRequestModel data) =>
    json.encode(data.toJson());

class ChangePasswordStudentRequestModel {
  final String oldPassword;
  final String newPassword;

  ChangePasswordStudentRequestModel({required this.oldPassword, required this.newPassword});

  Map<String, dynamic> toJson() => {
    "old_password": oldPassword.trim(),
    "new_password": newPassword.trim(),
  };
}