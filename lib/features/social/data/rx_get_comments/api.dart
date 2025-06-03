import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '../model/get_comments_model.dart';


final class GetCommentsApi {
  static final GetCommentsApi _singleton = GetCommentsApi._internal();
  GetCommentsApi._internal();
  static GetCommentsApi get instance => _singleton;

  Future<CommentsModel> getComments({required int id}) async {
    try {
      Response response = await getHttp(Endpoints.getComments(id: id));
      if (response.statusCode == 200 || response.statusCode == 201) {
        CommentsModel data = CommentsModel.fromRawJson(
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
 