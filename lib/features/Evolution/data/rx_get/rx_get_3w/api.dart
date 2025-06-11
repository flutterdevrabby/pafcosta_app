import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:pafcosta/features/Evolution/data/rx_get/model/evolution_model_3w.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';


final class Evoluation3wApi {
  static final Evoluation3wApi _singleton = Evoluation3wApi._internal();
  Evoluation3wApi._internal();
  static Evoluation3wApi get instance => _singleton;

  Future<EvoluationModel3W> evoluation3W({
    required int userId,
    
  }) async {
    try {
      Response response = await getHttp(
        Endpoints.evoluation3W(userId: userId),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        EvoluationModel3W data = EvoluationModel3W.fromRawJson(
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
