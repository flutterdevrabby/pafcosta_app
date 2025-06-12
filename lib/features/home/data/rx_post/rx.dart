/* import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../constants/app_constants.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/rx_base.dart';
import 'api.dart';

final class PostSignupRx extends RxResponseInt<Map> {
  final api = PostSignupApi.instance;

  PostSignupRx({required super.empty, required super.dataFetcher});

  ValueStream<Map> get postSignupRxStream => dataFetcher.stream;

  Future<bool> postSignupRx({
    required String name,
    required String email,
    required String nif,
    required String password,
    required String jobPositionId,
    required String yearsInCompany,
  }) async {
    try {
      Map data = await api.postSignup(
        name: name,
        email: email,
        nif: nif,
        password: password,
        jobPositionId: jobPositionId,
        yearsInCompany: yearsInCompany,
      );
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(data) {
   
   

    var token = data.data!.token!;
    appData.write(kKeyAccessToken, token);
    appData.write(kKeyIsLoggedIn, true);
    DioSingleton.instance.update(token);
    dataFetcher.sink.add(data);
    return true;
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(
          title: 'Warning',
          message: error.response!.data["error"],
        );
      } else {
        ToastUtil.showShortToast(
          title: 'Warning',
          message: error.response!.data["error"],
        );
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
 */