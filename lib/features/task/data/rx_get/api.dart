import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import 'model/core_task_model.dart';

final class CoreTaskApi {
  static final CoreTaskApi _singleton = CoreTaskApi._internal();
  CoreTaskApi._internal();
  static CoreTaskApi get instance => _singleton;

  Future<CoreTaskModel> coreTask({required int userId}) async {
    try {
      Response response = await getHttp(Endpoints.coreTask(userId: userId));
      if (response.statusCode == 200 || response.statusCode == 201) {
        CoreTaskModel data = CoreTaskModel.fromRawJson(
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
