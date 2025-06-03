import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '../model/post_bookmark_model.dart';


final class PostBookmarkApi {
  static final PostBookmarkApi _singleton = PostBookmarkApi._internal();
  PostBookmarkApi._internal();
  static PostBookmarkApi get instance => _singleton;

  Future<PostBookmarkModel> postBookmark({required int id}) async {
    try {
       Map data = {"post_id": id};
      Response response = await postHttp(Endpoints.addBookmardPost(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        PostBookmarkModel data = PostBookmarkModel.fromRawJson(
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
