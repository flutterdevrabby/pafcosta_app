import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '../models/favorite_model.dart';


final class GetFavoriteApi {
  static final GetFavoriteApi _singleton = GetFavoriteApi._internal();
  GetFavoriteApi._internal();
  static GetFavoriteApi get instance => _singleton;

  Future<FavoriteModel> getFavorite(
{required int userId}
  ) async {
    try {
      Response response = await getHttp(Endpoints.favorite(userId: userId));
      if (response.statusCode == 200 || response.statusCode == 201) {
        FavoriteModel data = FavoriteModel.fromRawJson(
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
