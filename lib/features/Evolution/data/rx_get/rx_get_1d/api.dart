import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/evolution_model_1d.dart';


final class Evoluation1DApi {
  static final Evoluation1DApi _singleton = Evoluation1DApi._internal();
  Evoluation1DApi._internal();
  static Evoluation1DApi get instance => _singleton;

  Future<EvoluationModel1D> evoluation1d({
    required int userId,
    
  }) async {
    try {
      Response response = await getHttp(
        Endpoints.evoluation1Days(userId: userId),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        EvoluationModel1D data = EvoluationModel1D.fromRawJson(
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
