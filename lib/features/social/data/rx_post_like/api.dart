import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '../model/post_like_model.dart';


final class PostLikeApi {
  static final PostLikeApi _singleton = PostLikeApi._internal();
  PostLikeApi._internal();
  static PostLikeApi get instance => _singleton;

  Future<PostLikeModel> postLike({

    required int id,
  }) async {
    try {
     // Map data = {"post_id": id};
      Response response = await postHttp(Endpoints.addLikePost(id), );
      if (response.statusCode == 200 || response.statusCode == 201) {
        PostLikeModel data = PostLikeModel.fromRawJson(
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
