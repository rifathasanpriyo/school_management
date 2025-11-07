

import 'package:dartz/dartz.dart';

import '../../../../../core/constants/app_urls.dart';
import '../../../../../core/errors/exceptions.dart';
import '../../../../../core/errors/failures.dart';
import '../../../../../core/local_database/auth_db.dart';
import '../../../../../core/network/api_client.dart';
import '../models/change_password_student_request_model.dart';

class ChangePasswordStudentRemoteDataSource {
  static Future<Either<Failure, void>> changePasswordStudent(
    ChangePasswordStudentRequestModel payload,
  ) async {
    try {
      await ApiClient.post(
        url: AppUrls.studentChangePassword,
        body: changePasswordStudentRequestModelToJson(payload),
        token: await AuthLocalDB.getToken(),
      );
      return Right(null);
    } catch (e, stackTrack) {
      return left(handleException(e, stackTrack));
    }
  }
}
