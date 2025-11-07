part of 'teacher_attendance_bloc.dart';

@immutable
sealed class TeacherAttendanceEvent {}


//!for get batch overview
class GetTeacherBatchOverViewEvent extends TeacherAttendanceEvent { 
  final int ? semesterId;
  final DateTimeRange ? selectedDateRange;
  GetTeacherBatchOverViewEvent({this.semesterId,this.selectedDateRange});
}

//!for get student list
class GetStudentListEvent extends TeacherAttendanceEvent { 
  final int id;
  final String? date;
  final int ? subjectId;
  GetStudentListEvent({required this.id,required this.date,required this.subjectId });
}



//!for create attendance
class CreateAttendanceTeacherEvent extends TeacherAttendanceEvent { 
 final List<AttendanceList> attendanceListModel;
 final DateTime? date;
 final int? subjectSemesterId;


  CreateAttendanceTeacherEvent({required this.attendanceListModel,required this.date,required this.subjectSemesterId});
}

//!update attendance
class UpdateAttendanceTeacherEvent extends TeacherAttendanceEvent { 
final int attendanceId;
final String status;
  UpdateAttendanceTeacherEvent({required this.attendanceId,required this.status});
}