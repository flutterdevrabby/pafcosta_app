import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../models/task_history_model.dart';

final class HistoryTaskApi {
  static final HistoryTaskApi _singleton = HistoryTaskApi._internal();
  HistoryTaskApi._internal();
  static HistoryTaskApi get instance => _singleton;

  Future<TaskHistoryModel> historyTask({required int userId}) async {
    try {
      Response response = await getHttp(Endpoints.historytask(userId: userId));
      if (response.statusCode == 200 || response.statusCode == 201) {
        TaskHistoryModel data = TaskHistoryModel.fromRawJson(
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
