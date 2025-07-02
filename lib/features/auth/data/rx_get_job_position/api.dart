import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import 'model/job_poistion_model.dart';

final class JobPositionApi {
  static final JobPositionApi _singleton = JobPositionApi._internal();
  JobPositionApi._internal();
  static JobPositionApi get instance => _singleton;

  Future<JobPostionModel> jobPosition() async {
    try {
      Response response = await getHttp(Endpoints.jobPositionEnd());
      if (response.statusCode == 200 || response.statusCode == 201) {
        JobPostionModel data = JobPostionModel.fromRawJson(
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
