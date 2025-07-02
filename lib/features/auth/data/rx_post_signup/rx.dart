import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import 'api.dart';
import 'model/post_signup_model.dart';

final class PostSignupRx extends RxResponseInt<SignupModel> {
  final api = PostSignupApi.instance;

  PostSignupRx({required super.empty, required super.dataFetcher});

  ValueStream<SignupModel> get postSignupRxStream => dataFetcher.stream;

  Future<bool> postSignupRx({
    required String name,
    required String email,
    required String nif,
    required String password,
    required String jobPositionId,
    required String yearsInCompany,
  }) async {
    try {
      SignupModel data = await api.postSignup(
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
  handleSuccessWithReturn(SignupModel data) {
    dataFetcher.sink.add(data);
    return true;
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(
          title: 'Warning',
          message: error.response!.data["message"],
        );
      } else {
        if (error.response!.statusCode == 401) {
          ToastUtil.showShortToast(
            title: 'UnAuthorised',
            message: error.response!.data["message"],
          );
        } else {
          ToastUtil.showShortToast(
            title: 'Warning',
            message: error.response!.data["message"],
          );
        }
      }
      log(error.toString());
      dataFetcher.sink.addError(error);
      return false;
    }
  }
}
