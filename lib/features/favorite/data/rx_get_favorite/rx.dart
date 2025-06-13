import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../constants/app_constants.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/strean_cleaner.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';

import '../models/favorite_model.dart';
import 'api.dart';

final class GetFavoriteRx extends RxResponseInt<FavoriteModel> {
  final api = GetFavoriteApi.instance;

  GetFavoriteRx({required super.empty, required super.dataFetcher});

  ValueStream<FavoriteModel> get getFavoriteRxStream => dataFetcher.stream;

  Future<bool> getFavoriteRx({required int userId}) async {
    try {
      FavoriteModel data = await api.getFavorite(userId: userId);
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }


    @override
  handleSuccessWithReturn(FavoriteModel data) {

   
   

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
