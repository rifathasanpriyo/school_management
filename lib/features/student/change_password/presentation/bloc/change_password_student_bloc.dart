import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:meta/meta.dart';

import '../../data/data_sources/change_password_student_remote_data_source.dart';
import '../../data/models/change_password_student_request_model.dart';

part 'change_password_student_event.dart';
part 'change_password_student_state.dart';

class ChangePasswordStudentBloc extends Bloc<ChangePasswordStudentEvent, ChangePasswordStudentState> {
  ChangePasswordStudentBloc() : super(ChangePasswordStudentInitial()) {
    on<ChangePasswordEventStudent>(_changePasswordStudent);
  }
  Future<void> _changePasswordStudent(
    ChangePasswordEventStudent event,
    Emitter<ChangePasswordStudentState> emit,
  ) async {
    emit(ChangePasswordStudentLoading());
    try {
      final result = await ChangePasswordStudentRemoteDataSource.changePasswordStudent(
        event.changePasswordStudentModel,
      );
      result.fold((l) => emit(ChangePasswordStudentError( l.message)), (
        r,
      ) {
        emit(ChangePasswordStudentSuccess());
      });
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("error: $e \n stackTrace:$stackTrace");
      }
    }
  }

}
