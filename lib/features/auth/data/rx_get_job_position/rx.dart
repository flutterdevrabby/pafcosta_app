import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import 'api.dart';
import 'model/job_poistion_model.dart';

final class JobPositionRx extends RxResponseInt<JobPostionModel> {
  final api = JobPositionApi.instance;

  JobPositionRx({required super.empty, required super.dataFetcher});

  ValueStream<JobPostionModel> get jobPositionRxStream => dataFetcher.stream;

  Future<bool> jobPositionRx() async {
    try {
      JobPostionModel data = await api.jobPosition();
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
