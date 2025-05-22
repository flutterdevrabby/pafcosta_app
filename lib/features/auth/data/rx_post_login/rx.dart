import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../constants/app_constants.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/rx_base.dart';
import 'api.dart';
import 'model/post_login_model.dart';

final class PostLoginRx extends RxResponseInt<PostLoginModel> {
  final api = PostLoginApi.instance;

  PostLoginRx({required super.empty, required super.dataFetcher});

  ValueStream<PostLoginModel> get postLoginRxStream => dataFetcher.stream;

  Future<bool> postLoginRx({
    required String username,
    required String password,
  }) async {
    try {
      final PostLoginModel data = await api.postLogIn(
        email: username,
        password: password,
      );
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(PostLoginModel data) {
   // appData.write(kKeyUserNiceName, data.data?.userNicename ?? '');

    appData.write(kKeyUserId, data.data?.userId!);
    appData.write(kEmail, data.data?.userEmail!);
    appData.write(kKeyUserDisplayName, data.data?.userDisplayName ?? '');
    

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
