import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import 'api.dart';

final class PostVoteRx extends RxResponseInt<Map> {
  final api = PostVoteApi.instance;

  PostVoteRx({required super.empty, required super.dataFetcher});

  ValueStream<Map> get postVoteRxStream => dataFetcher.stream;

  Future<bool> postLoginRx({
    required int votingId,
    required int voteUserId,
  }) async {
    try {
      Map data = await api.postVoteApi(
        voteUserId: voteUserId,
        votingId: votingId,
      );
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
          message: error.response!.data["message"],
        );
      } else {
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
}
