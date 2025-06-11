import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/evolution_model_7d.dart';


final class Evoluation7DApi {
  static final Evoluation7DApi _singleton = Evoluation7DApi._internal();
  Evoluation7DApi._internal();
  static Evoluation7DApi get instance => _singleton;

  Future<EvoluationModel7D> evoluation7D({
    required int userId,
    
  }) async {
    try {
      Response response = await getHttp(
        Endpoints.evoluation7Days(userId: userId),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        EvoluationModel7D data = EvoluationModel7D.fromRawJson(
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
