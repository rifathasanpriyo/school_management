import 'dart:convert';

List<BatchOverViewTeacherResponseModel>
batchOverViewTeacherResponseModelFromJson(String str) =>
    List<BatchOverViewTeacherResponseModel>.from(
      json
          .decode(str)
          .map((x) => BatchOverViewTeacherResponseModel.fromJson(x)),
    );

class BatchOverViewTeacherResponseModel {
  final int? id;
  final String? semesterCode;
  final String? subject;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? department;
  final String? students;
  final String? attendancePending;
  final int? subjectSemesterId;
  final String? status;

  BatchOverViewTeacherResponseModel({
    this.id,
    this.semesterCode,
    this.subject,
    this.startDate,
    this.endDate,
    this.department,
    this.students,
    this.attendancePending,
    this.subjectSemesterId,
    this.status,
  });

  factory BatchOverViewTeacherResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => BatchOverViewTeacherResponseModel(
    id: json["id"],
    semesterCode: json["semester_code"],
    subject: json["subject"],
    startDate: json["start_date"] == null
        ? null
        : DateTime.parse(json["start_date"]),
    endDate: json["end_date"] == null ? null : DateTime.parse(json["end_date"]),
    department: json["department"],
    students: json["students"],
    attendancePending: json["attendance_pending"],
    subjectSemesterId: json["subject_semester_id"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "semester_code": semesterCode,
    "subject": subject,
    "start_date": startDate?.toIso8601String(),
    "end_date": endDate,
    "department": department,
    "students": students,
    "attendance_pending": attendancePending,
    "subject_semester_id": subjectSemesterId,
    "status": status,
  };
}
