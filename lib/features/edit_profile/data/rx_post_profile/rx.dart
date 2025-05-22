import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:pafcosta/helpers/all_routes.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/strean_cleaner.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import 'api.dart';

final class PostProfileRx extends RxResponseInt<Map> {
  final api = PostProfileApi.instance;

  PostProfileRx({required super.empty, required super.dataFetcher});

  ValueStream<Map> get postProfileRxStream => dataFetcher.stream;

  Future<bool> postLoginRx({
    required String userId,
    required String name,
    required String email,
    required File profileImage,
    required String jobPositionId, // Cargo na empressa dropdown value Id
    required String yearsInCompany,
    required String password,
  }) async {
    try {
      Map data = await api.postProfile(
        userId: userId,
        name: name,
        email: email,
        profileImage: profileImage,
        jobPositionId: jobPositionId,
        yearsInCompany: yearsInCompany,
        password: password,
      );
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  /*  @override
  handleSuccessWithReturn( data) {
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
