import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import '../model/post_submit_task_model.dart';
import 'api.dart';

final class PostSubmitTaskRx extends RxResponseInt<PostSubmitTaskModel> {
  final api = PostSubmitTaskApi.instance;

  PostSubmitTaskRx({required super.empty, required super.dataFetcher});

  ValueStream<PostSubmitTaskModel> get postSubmitTaskStream =>
      dataFetcher.stream;

  Future<bool> postSubmitTaskRx({
    required String userId,
    required String taskId,
    required String teamName,
    required String description,
    required List<String> attachments,
  }) async {
    try {
      PostSubmitTaskModel data = await api.postSubmitTask(
        userId: userId,
        taskId: taskId,
        description: teamName,
        teamName: description,
        attachments: attachments,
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
          message: error.response!.data["message"].toString(),
        );
      } else {
        ToastUtil.showShortToast(
          title: 'Warning',
          message: error.response!.data["message"].toString(),
        );
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
