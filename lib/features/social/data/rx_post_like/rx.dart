import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/strean_cleaner.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import '../model/post_like_model.dart';
import 'api.dart';

final class PostLikeRx extends RxResponseInt<PostLikeModel> {
  final api = PostLikeApi.instance;

  PostLikeRx({required super.empty, required super.dataFetcher});

  ValueStream get postLikeModelStream => dataFetcher.stream;

  Future<bool> postLikeRx({required int id}) async {
    try {
      final PostLikeModel data = await api.postLike(id: id);
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  /*   @override
  handleSuccessWithReturn(PostLikeModel data) {
    dataFetcher.sink.add(data);
    return true;
  } */

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(
          title: 'Warning',
          message: error.response!.data,
        );
      }
      if (error.response!.statusCode == 401) {
        totalDataClean();
        NavigationService.navigateToUntilReplacement(Routes.logInScreen);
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
