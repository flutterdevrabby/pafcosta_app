import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import 'model/home_model.dart';

final class HomeApi {
  static final HomeApi _singleton = HomeApi._internal();
  HomeApi._internal();
  static HomeApi get instance => _singleton;

  Future<HomeModel> homeApi({required int userId}) async {
    try {
      Response response = await getHttp(Endpoints.home(userId: userId));
      if (response.statusCode == 200 || response.statusCode == 201) {
        HomeModel data = HomeModel.fromRawJson(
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
