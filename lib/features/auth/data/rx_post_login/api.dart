import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import 'model/post_login_model.dart';

final class PostLoginApi {
  static final PostLoginApi _singleton = PostLoginApi._internal();
  PostLoginApi._internal();
  static PostLoginApi get instance => _singleton;

  Future<PostLoginModel> postLogIn({
    required String email,
    required String password,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "identifier": email,
        "password": password,
      });

      Response response = await postHttp(Endpoints.logIn(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        PostLoginModel data = PostLoginModel.fromRawJson(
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
