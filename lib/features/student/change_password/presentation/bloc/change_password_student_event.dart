part of 'change_password_student_bloc.dart';

@immutable
sealed class ChangePasswordStudentEvent {}


final class ChangePasswordEventStudent extends ChangePasswordStudentEvent {
  final  ChangePasswordStudentRequestModel changePasswordStudentModel;
  ChangePasswordEventStudent(this.changePasswordStudentModel);
}