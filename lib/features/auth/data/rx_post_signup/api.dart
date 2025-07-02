import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import 'model/post_signup_model.dart';

final class PostSignupApi {
  static final PostSignupApi _singleton = PostSignupApi._internal();
  PostSignupApi._internal();

  static PostSignupApi get instance => _singleton;

  Future<SignupModel> postSignup({
    required String name,
    required String email,
    required String nif,
    required String password,
    required String jobPositionId,
    required String yearsInCompany,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "name": name,
        "email": email,
        "nif": nif,
        "password": password,
        "job_position_id": jobPositionId,
        "years_in_company": yearsInCompany,
      });
      Response response = await postHttp(Endpoints.signup(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        SignupModel data = SignupModel.fromRawJson(json.encode(response.data));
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
