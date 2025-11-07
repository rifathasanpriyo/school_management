import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:meta/meta.dart';

import '../../data/data_sources/change_password_teacher_remote_data_source.dart';
import '../../data/models/change_password_teacher_request_model.dart';

part 'change_password_teacher_event.dart';
part 'change_password_teacher_state.dart';

class ChangePasswordTeacherBloc extends Bloc<ChangePasswordTeacherEvent, ChangePasswordTeacherState> {
  ChangePasswordTeacherBloc() : super(ChangePasswordTeacherInitial()) {
    on<ChangePasswordEventTeacher>(_changePasswordTeacher);
  }
  Future<void> _changePasswordTeacher(
    ChangePasswordEventTeacher event,
    Emitter<ChangePasswordTeacherState> emit,
  ) async {
    emit(ChangePasswordTeacherLoading());
    try {
      final result = await ChangePasswordTeacherRemoteDataSource.changePasswordTeacher(
        event.changePasswordRequestModelJob,
      );
      result.fold((l) => emit(ChangePasswordTeacherError( l.message)), (
        r,
      ) {
        emit(ChangePasswordTeacherSuccess());
      });
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("error: $e \n stackTrace:$stackTrace");
      }
    }
  }
}
