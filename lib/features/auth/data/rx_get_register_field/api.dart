/* import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';

final class CompanyPositionApi {
  static final CompanyPositionApi _singleton = CompanyPositionApi._internal();
  CompanyPositionApi._internal();
  static CompanyPositionApi get instance => _singleton;

  Future<CompanyPositionModel> companyPosition() async {
    try {
    
      Response response = await getHttp(Endpoints.companyJobPosition());
      if (response.statusCode == 200 || response.statusCode == 201) {
        CompanyPositionModel data = CompanyPositionModel.fromRawJson(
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
 */