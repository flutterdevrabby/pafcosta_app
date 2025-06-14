import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import 'api.dart';
import 'model/password_reset_model.dart';

final class PasswordResetRx extends RxResponseInt<PasswordResetModel> {
  final api = PasswordResetApi.instance;

  PasswordResetRx({required super.empty, required super.dataFetcher});

  ValueStream<PasswordResetModel> get passwordResetRxStream =>
      dataFetcher.stream;

  Future<bool> passwordResetRx({
    required String nif,
    required String newPassword,
  }) async {
    try {
      PasswordResetModel data = await api.passwordReset(
        newPassword: newPassword,
        nif: nif,
      );
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  /* @override
  handleSuccessWithReturn(PasswordResetModel data) {
    
    dataFetcher.sink.add(data);
    return true;
  } */

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(
          title: 'Warning',
          message: error.response!.data["message"],
        );
      }
      if (error.response!.statusCode == 401) {
        ToastUtil.showShortToast(
          title: 'Unauthorised',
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
