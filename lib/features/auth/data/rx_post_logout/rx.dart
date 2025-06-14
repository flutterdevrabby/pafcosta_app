import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:pafcosta/helpers/strean_cleaner.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import 'api.dart';
import 'model/logout_model.dart';

final class LogoutRx extends RxResponseInt<LogoutModel> {
  final api = LogoutApi.instance;

  LogoutRx({required super.empty, required super.dataFetcher});

  ValueStream<LogoutModel> get logoutRxStream => dataFetcher.stream;

  Future<bool> logoutRx() async {
    try {
      LogoutModel data = await api.logout();
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(LogoutModel data) {
    totalDataClean();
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
