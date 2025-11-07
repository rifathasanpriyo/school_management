import 'dart:convert';

List<CurrentSemesterListModel> currentSemesterListModelFromJson(String str) =>
    List<CurrentSemesterListModel>.from(
      json.decode(str).map((x) => CurrentSemesterListModel.fromJson(x)),
    );

String currentSemesterListModelToJson(List<CurrentSemesterListModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CurrentSemesterListModel {
  final int? id;
  final String? department;
  final String? departmentShortName;
  final int? departmentId;
  final String? semesterCode;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? status;
  final String? totalPresent;
  final String? totalAbsent;
  final String? totalNoAction;
  final String? totalLeave;
  final String? totalLate;

  CurrentSemesterListModel({
    this.id,
    this.department,
    this.departmentShortName,
    this.departmentId,
    this.semesterCode,
    this.startDate,
    this.endDate,
    this.status,
    this.totalPresent,
    this.totalAbsent,
    this.totalNoAction,
    this.totalLeave,
    this.totalLate,
  });

  factory CurrentSemesterListModel.fromJson(Map<String, dynamic> json) =>
      CurrentSemesterListModel(
        id: json["id"],
        department: json["department"],
        departmentShortName: json["department_short_name"],
        departmentId: json["department_id"],
        semesterCode: json["semester_code"],
        startDate: json["start_date"] == null
            ? null
            : DateTime.parse(json["start_date"]),
        endDate: json["end_date"] == null
            ? null
            : DateTime.parse(json["end_date"]),
        status: json["status"],
        totalPresent: json["total_present"],
        totalAbsent: json["total_absent"],
        totalNoAction: json["total_no_action"],
        totalLeave: json["total_leave"],
        totalLate: json["total_late"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "department": department,
    "department_short_name": departmentShortName,
    "department_id": departmentId,
    "semester_code": semesterCode,
    "start_date": startDate?.toIso8601String(),
    "end_date": endDate,
    "status": status,
    "total_present": totalPresent,
    "total_absent": totalAbsent,
    "total_no_action": totalNoAction,
    "total_leave": totalLeave,
    "total_late": totalLate,
  };
}
