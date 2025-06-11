import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:pafcosta/features/Evolution/data/rx_get/model/evolution_model_7d.dart';
import 'package:pafcosta/helpers/all_routes.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/strean_cleaner.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import 'api.dart';




final class Evoluation7DRx extends RxResponseInt<EvoluationModel7D> {
  final api = Evoluation7DApi.instance;

  Evoluation7DRx({required super.empty, required super.dataFetcher});

  ValueStream<EvoluationModel7D> get evoluation7DRxStream => dataFetcher.stream;

  Future<bool> evoluation7DRx({ required int userId,
  }) async {
    try {
      EvoluationModel7D data = await api.evoluation7D(userId: userId);
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  /* @override
  handleSuccessWithReturn(ProfileModel data) {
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
        totalDataClean();
        NavigationService.navigateToUntilReplacement(Routes.logInScreen);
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
