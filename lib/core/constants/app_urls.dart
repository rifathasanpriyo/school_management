import 'package:flutter_dotenv/flutter_dotenv.dart';

final bool isLive = true;

class AppUrls {
  static String imageUrl = dotenv.env['IMAGE_URL']!;
  static String appVersionUrl = dotenv.env['APP_VERSION_URL']!;

  static String baseUrl = isLive
      ? dotenv.env['BASE_URL']!
      : "http://10.10.220.45:9501/api/v1";

  //!for teacher
  static String teacherLogin = '$baseUrl/auth/teacher/login';
  static String teacherProfile = '$baseUrl/teacher/profile';
  static String teacherAttendance = '$baseUrl/teacher/student-attendance';
  static String offeringSubject = '$baseUrl/teacher/subject-semester';
  static String branchList = '$baseUrl/teacher/student-attendance/branch';
  static String teacherChangePassword = '$baseUrl/teacher/profile/change-password';

  //!for student
  static String studentLogin = '$baseUrl/auth/student/login';
  static String studentProfile = '$baseUrl/student/profile';
  static String studentCurrentSemester = '$baseUrl/student/attendance/semester';
    static String studentChangePassword = '$baseUrl/student/profile/change-password';

  //static String studentSingleSemester = '$baseUrl/student/attendance/semester/';
}
