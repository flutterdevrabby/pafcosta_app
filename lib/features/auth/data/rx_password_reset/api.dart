import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import 'model/password_reset_model.dart';

final class PasswordResetApi {
  static final PasswordResetApi _singleton = PasswordResetApi._internal();
  PasswordResetApi._internal();
  static PasswordResetApi get instance => _singleton;

  Future<PasswordResetModel> passwordReset({
    required String nif,
    required String newPassword,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "nif": nif,
        "new_password": newPassword,
      });

      Response response = await postHttp(Endpoints.passwordReset(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        PasswordResetModel data = PasswordResetModel.fromRawJson(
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
