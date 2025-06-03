import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';

import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';

final class SubmitPostApi {
  static final SubmitPostApi _singleton = SubmitPostApi._internal();
  SubmitPostApi._internal();
  static SubmitPostApi get instance => _singleton;

  Future<Map> submitPost({
    required String content,
    required String title,
    required List<File> files,
  }) async {
    try {
       final formData = FormData();

    // Add text fields
    formData.fields.addAll([
      MapEntry('content', content),
      MapEntry('title', title),
    ]);

    // Add file list
    for (var file in files) {
      final fileName = file.path.split('/').last;
      formData.files.add(
        MapEntry(
          'files[]', // 👈 must match your Postman key
          await MultipartFile.fromFile(file.path, filename: fileName),
        ),
      );
    }

      Response response = await postHttp(
        Endpoints.submitSocialPost(),
        formData,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map data = json.decode(json.encode(response.data));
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
