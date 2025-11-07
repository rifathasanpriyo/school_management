part of 'change_password_student_bloc.dart';

@immutable
sealed class ChangePasswordStudentState {}

final class ChangePasswordStudentInitial extends ChangePasswordStudentState {}


final class ChangePasswordStudentLoading extends ChangePasswordStudentState {}

final class ChangePasswordStudentSuccess extends ChangePasswordStudentState {}
final class ChangePasswordStudentError extends ChangePasswordStudentState {
  final String errorMessage;
  ChangePasswordStudentError(this.errorMessage);
}