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
    String? title,
    List<File>? files,
  }) async {
    try {
    final Map<String, dynamic> formDataMap = { 
        'content': content,
        'title': title,
    
    };

    final formData = FormData.fromMap(formDataMap);

     // Attach multiple images
    if (files != null && files.isNotEmpty) {
      for (int i = 0; i < files.length; i++) {
        final file = files[i];
        final fileName = file.path.split('/').last;

        formData.files.add(
          MapEntry(
            'files[]', 
            await MultipartFile.fromFile(
              file.path,
              filename: fileName,
            ),
          ),
        );
      }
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
