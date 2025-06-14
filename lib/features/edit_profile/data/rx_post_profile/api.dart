import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '../rx_get_profile/model/profile_model.dart';

final class PostProfileApi {
  static final PostProfileApi _singleton = PostProfileApi._internal();
  PostProfileApi._internal();
  static PostProfileApi get instance => _singleton;

  Future<ProfileModel> postProfile({
    required String userId,
    String? name,
    String? email,
    File? profileImage,
    String? jobPositionId,
    String? yearsInCompany,
    String? password,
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

      if (profileImage != null) {
        formDataMap['profile_image'] = await MultipartFile.fromFile(
          profileImage.path,
         // filename: profileImage.path.split('/').last,
        );
      }

      FormData formData = FormData.fromMap(formDataMap);

      Response response = await postHttp(
        Endpoints.userProfileUpdate(),
        formData,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
       
        ProfileModel data = ProfileModel.fromRawJson(
          json.encode(response.data),
        );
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
