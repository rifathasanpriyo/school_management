part of 'change_password_teacher_bloc.dart';

@immutable
sealed class ChangePasswordTeacherEvent {}


final class ChangePasswordEventTeacher extends ChangePasswordTeacherEvent {
  final  ChangePasswordTeacherRequestModel changePasswordRequestModelJob;
  ChangePasswordEventTeacher(this.changePasswordRequestModelJob);
}