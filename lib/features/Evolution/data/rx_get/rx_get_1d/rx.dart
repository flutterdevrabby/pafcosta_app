import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:pafcosta/helpers/all_routes.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/strean_cleaner.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import '../model/evolution_model_1d.dart';
import 'api.dart';




final class Evoluation1DRx extends RxResponseInt<EvoluationModel1D> {
  final api = Evoluation1DApi.instance;

  Evoluation1DRx({required super.empty, required super.dataFetcher});

  ValueStream<EvoluationModel1D> get evoluation1DRxStream => dataFetcher.stream;

  Future<bool> evoluation1DRx({ required int userId,
  }) async {
    try {
      EvoluationModel1D data = await api.evoluation1d(userId: userId);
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
