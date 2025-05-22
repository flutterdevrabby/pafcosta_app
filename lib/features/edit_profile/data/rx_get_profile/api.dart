import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import 'model/profile_model.dart';

final class UserProfileApi {
  static final UserProfileApi _singleton = UserProfileApi._internal();
  UserProfileApi._internal();
  static UserProfileApi get instance => _singleton;

  Future<ProfileModel> userProfile({required int userId}) async {
    try {
      Response response = await getHttp(Endpoints.userProfile(userId: userId));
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
