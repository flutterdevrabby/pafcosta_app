import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:pafcosta/helpers/all_routes.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/strean_cleaner.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';

import '../models/bookmark_model.dart';
import 'api.dart';

final class GetBookmarkRx extends RxResponseInt<GetBookmarkModel> {
  final api = GetBookmarkApi.instance;

  GetBookmarkRx({required super.empty, required super.dataFetcher});

  ValueStream<GetBookmarkModel> get getBookmarkRxStream =>
      dataFetcher.stream;

  Future<bool> getBookmarkRx({required int id}) async {
    try {
      GetBookmarkModel data = await api.getBookmark(id: id);
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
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
      
       if(error.response!.statusCode == 401){
        totalDataClean();
        NavigationService.navigateToUntilReplacement(Routes.logInScreen);
      }else {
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
 