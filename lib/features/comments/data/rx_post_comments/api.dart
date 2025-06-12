import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';

final class PostCommentApi {
  static final PostCommentApi _singleton = PostCommentApi._internal();
  PostCommentApi._internal();
  static PostCommentApi get instance => _singleton;

  Future<Map> postComment({required String id, required String content}) async {
    try {
    
      FormData formData = FormData.fromMap({
        "post_id": id,
        "content": content,
      });

      Response response = await postHttp(
        Endpoints.addCommentsPost(),
        formData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data is Map
            ? Map<String, dynamic>.from(response.data)
            : json.decode(json.encode(response.data));
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
