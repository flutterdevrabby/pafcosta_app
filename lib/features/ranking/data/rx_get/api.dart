import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../models/ranking_model.dart';

final class RankingLevelAPi {
  static final RankingLevelAPi _singleton = RankingLevelAPi._internal();
  RankingLevelAPi._internal();
  static RankingLevelAPi get instance => _singleton;

  Future<RankingLevelModel> rankingLevelAPi({required int userId}) async {
    try {
      Response response = await getHttp(Endpoints.rankingLevel(userId: userId));
      if (response.statusCode == 200 || response.statusCode == 201) {
        RankingLevelModel data = RankingLevelModel.fromRawJson(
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
