import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:pafcosta/helpers/all_routes.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/strean_cleaner.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import '../models/post_comment_model.dart';
import 'api.dart';

final class PostCommentRx extends RxResponseInt<PostCommentModel> {
  final api = PostCommentApi.instance;

  PostCommentRx({required super.empty, required super.dataFetcher});

  ValueStream get postCommentApiStream => dataFetcher.stream;

  Future<bool> postLikeRx({required int id, required String content}) async {
    try {
      final PostCommentModel data = await api.postComment(id: id, content: content);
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
