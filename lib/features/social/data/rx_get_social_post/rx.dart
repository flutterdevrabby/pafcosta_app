import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import '../model/get_social_post_model.dart';
import 'api.dart';

final class GetSocailPostRx extends RxResponseInt<GetSocialPostModel> {
  final api = GetSocialPostApi.instance;

  GetSocailPostRx({required super.empty, required super.dataFetcher});

  ValueStream<GetSocialPostModel> get getSocialPostRxStream =>
      dataFetcher.stream;

  Future<bool> getSocialPostRx() async {
    try {
      GetSocialPostModel data = await api.getSocialPost();
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

 @override
  handleSuccessWithReturn(GetSocialPostModel data) {
    dataFetcher.sink.add(data);
    return true;
  }
  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(
          title: 'Warning 1',
          message: error.response!.data["error"],
        );
      } else {
        ToastUtil.showShortToast(
          title: 'Warning 2',
          message: error.response!.data["error"],
        );
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
