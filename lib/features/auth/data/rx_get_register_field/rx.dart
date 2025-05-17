/* import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../constants/app_constants.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/rx_base.dart';
import 'api.dart';

final class CompanyPositionRx extends RxResponseInt<CompanyPositionModel> {
  final api = CompanyPositionApi.instance;

  CompanyPositionRx({required super.empty, required super.dataFetcher});

  ValueStream<CompanyPositionModel> get companyPositionRxStream =>
      dataFetcher.stream;

  Future<bool> postLoginRx() async {
    try {
      final CompanyPositionModel data = await api.companyPosition();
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
 */