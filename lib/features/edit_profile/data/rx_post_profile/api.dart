import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';

final class PostProfileApi {
  static final PostProfileApi _singleton = PostProfileApi._internal();
  PostProfileApi._internal();
  static PostProfileApi get instance => _singleton;

  Future<Map> postProfile({
    required String userId,
    required String name,
    required String email,
    required File profileImage,
    required String jobPositionId, // Cargo na empressa dropdown value Id
    required String yearsInCompany,
    required String password,
  }) async {
    try {
      final Map<String, dynamic> formDataMap = {
        'user_id': userId,
        'name': name,
        'email': email,
        'job_position_id': jobPositionId,
        'years_in_company': yearsInCompany,
        'password': password,
      };
      formDataMap['profile_image'] = await MultipartFile.fromFile(
        profileImage.path,
        filename: profileImage.path.split('/').last,
      );

      FormData formData = FormData.fromMap(formDataMap);

      Response response = await postHttp(
        Endpoints.userProfileUpdate(),
        formData,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map data = json.decode(json.encode(response.data));
        return data;
      } else {
        // Handle non-200 status code errors
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors
      rethrow;
    }
  }
}
