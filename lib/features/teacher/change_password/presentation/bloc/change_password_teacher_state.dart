part of 'change_password_teacher_bloc.dart';

@immutable
sealed class ChangePasswordTeacherState {}

final class ChangePasswordTeacherInitial extends ChangePasswordTeacherState {}


final class ChangePasswordTeacherLoading extends ChangePasswordTeacherState {}

final class ChangePasswordTeacherSuccess extends ChangePasswordTeacherState {}

final class ChangePasswordTeacherError extends ChangePasswordTeacherState {
  final String errorMessage;
  ChangePasswordTeacherError(this.errorMessage);
}