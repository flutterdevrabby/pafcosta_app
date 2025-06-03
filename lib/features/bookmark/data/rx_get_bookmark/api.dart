import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '../models/bookmark_model.dart';



final class GetBookmarkApi {
  static final GetBookmarkApi _singleton = GetBookmarkApi._internal();
  GetBookmarkApi._internal();
  static GetBookmarkApi get instance => _singleton;

  Future<GetBookmarkModel> getBookmark({required int id}) async {
    try {
      Response response = await getHttp(Endpoints.getBookmarks(id: id));
      if (response.statusCode == 200 || response.statusCode == 201) {
        GetBookmarkModel data = GetBookmarkModel.fromRawJson(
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
 