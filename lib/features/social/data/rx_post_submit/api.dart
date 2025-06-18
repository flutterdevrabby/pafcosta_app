import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

import '/networks/endpoints.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/exception_handler/data_source.dart';

final class SubmitPostApi {
  static final SubmitPostApi _singleton = SubmitPostApi._internal();
  SubmitPostApi._internal();
  static SubmitPostApi get instance => _singleton;

  Future<Map> submitPost({
    required String content,
    required String title,
    List<XFile>? files,
  }) async {
    try {
      FormData data = FormData.fromMap({"content": content, "title": title});

      if (files != null && files.isNotEmpty) {
        for (var file in files) {
          if (await File(file.path).exists()) {
            data.files.add(
              MapEntry('files[]', await MultipartFile.fromFile(file.path)),
            );
          }
        }
      }

      // if (files != null && files.isNotEmpty) {
      //   for (var image in files) {
      //     if (await File(image.path).exists()) {
      //       data.files.add(
      //         MapEntry('files[]', await MultipartFile.fromFile(image.path)),
      //       );
      //     }
      //   }
      // }

      Response response = await postHttp(Endpoints.submitSocialPost(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
