
import 'dart:convert';

List<SubjectListResponseTeacherModel> subjectListResponseTeacherModel(String str) => List<SubjectListResponseTeacherModel>.from(json.decode(str).map((x) => SubjectListResponseTeacherModel.fromJson(x)));

class SubjectListResponseTeacherModel {
    final int? subjectSemesterId;
    final String? subjectName;
    final String? teacherName;
    final int? semesterId;
    final int? subjectId;

    SubjectListResponseTeacherModel({
        this.subjectSemesterId,
        this.subjectName,
        this.teacherName,
        this.semesterId,
        this.subjectId,
    });

    factory SubjectListResponseTeacherModel.fromJson(Map<String, dynamic> json) => SubjectListResponseTeacherModel(
        subjectSemesterId: json["subject_semester_id"],
        subjectName: json["subject_name"],
        teacherName: json["teacher_name"],
        semesterId: json["semester_id"],
        subjectId: json["subject_id"],
    );

    Map<String, dynamic> toJson() => {
          "subject_semester_id": subjectSemesterId,
        "subject_name": subjectName,
        "teacher_name": teacherName,
        "semester_id": semesterId,
        "subject_id": subjectId,
    };
}