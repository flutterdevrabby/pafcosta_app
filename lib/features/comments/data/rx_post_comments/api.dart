import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '../models/post_comment_model.dart';



final class PostCommentApi {
  static final PostCommentApi _singleton = PostCommentApi._internal();
  PostCommentApi._internal();
  static PostCommentApi get instance => _singleton;

  Future<PostCommentModel> postComment({required int id, required String content}) async {
    try {
       Map data = {"post_id": id, "content" : content};
      Response response = await postHttp(Endpoints.addCommentsPost(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        PostCommentModel data = PostCommentModel.fromRawJson(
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
