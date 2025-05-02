import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '../model/post_submit_task_model.dart';

final class PostSubmitTaskApi {
  static final PostSubmitTaskApi _singleton = PostSubmitTaskApi._internal();
  PostSubmitTaskApi._internal();
  static PostSubmitTaskApi get instance => _singleton;

  Future<PostSubmitTaskModel> postSubmitTask({
    required int taskId,
    required String teamName,
    required String description,
    required List<String> attachments,
  }) async {
    try {
      FormData formData = FormData.fromMap({
        "task_id": taskId,
        "team_name": teamName,
        "description": description,
        "attachments": attachments,
      });

      Response response = await postHttp(Endpoints.taskPost(), formData);
      if (response.statusCode == 200 || response.statusCode == 201) {
        PostSubmitTaskModel data = PostSubmitTaskModel.fromRawJson(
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
