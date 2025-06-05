import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import 'model/task_filtering_model.dart';


final class TaskFilteringApi {
  static final TaskFilteringApi _singleton = TaskFilteringApi._internal();
  TaskFilteringApi._internal();
  static TaskFilteringApi get instance => _singleton;

  Future<TaskFilteringModel> taskFiltering({required int userId}) async {
    try {
      Response response = await getHttp(Endpoints.taskFilter(userId: userId));
      if (response.statusCode == 200 || response.statusCode == 201) {
        TaskFilteringModel data = TaskFilteringModel.fromRawJson(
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
