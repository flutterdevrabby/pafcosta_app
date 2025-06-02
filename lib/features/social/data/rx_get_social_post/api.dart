import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '../model/get_social_post_model.dart';

final class GetSocialPostApi {
  static final GetSocialPostApi _singleton = GetSocialPostApi._internal();
  GetSocialPostApi._internal();
  static GetSocialPostApi get instance => _singleton;

  Future<GetSocialPostModel> getSocialPost({
  bool? isCompany, bool? trendings
  }) async {
    try {
      Response response = await getHttp(Endpoints.socailPost(isCompany: isCompany,trendings: trendings));
      if (response.statusCode == 200 || response.statusCode == 201) {
        GetSocialPostModel data = GetSocialPostModel.fromRawJson(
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
