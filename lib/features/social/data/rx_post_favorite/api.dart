import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '../model/post_bookmark_model.dart';

final class PostFavoriteApi {
  static final PostFavoriteApi _singleton = PostFavoriteApi._internal();
  PostFavoriteApi._internal();
  static PostFavoriteApi get instance => _singleton;

  Future<PostFavoriteModel> postFavorite({required int postId}) async {
    try {
      FormData data = FormData.fromMap({"post_id": postId});
      Response response = await postHttp(Endpoints.addfavoritePost(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        PostFavoriteModel data = PostFavoriteModel.fromRawJson(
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
