/* import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:pafcosta/features/social/data/model/comments_model.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';


final class GetCommentsModelApi {
  static final GetCommentsModelApi _singleton = GetCommentsModelApi._internal();
  GetCommentsModelApi._internal();
  static GetCommentsModelApi get instance => _singleton;

  Future<CommentsPostModel> getSocialPost() async {
    try {
      Response response = await getHttp(Endpoints.socailPost());
      if (response.statusCode == 200 || response.statusCode == 201) {
        CommentsPostModel data = CommentsPostModel.fromRawJson(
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
 */