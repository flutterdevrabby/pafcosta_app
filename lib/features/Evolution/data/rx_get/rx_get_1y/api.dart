import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/evolution_model_1y.dart';


final class Evoluation1YApi {
  static final Evoluation1YApi _singleton = Evoluation1YApi._internal();
  Evoluation1YApi._internal();
  static Evoluation1YApi get instance => _singleton;

  Future<EvoluationModel1Y> evoluation1Y({
    required int userId,
  }) async {
    try {
      Response response = await getHttp(
        Endpoints.evoluation1Y(userId: userId),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        EvoluationModel1Y data = EvoluationModel1Y.fromRawJson(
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
