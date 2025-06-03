import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:pafcosta/helpers/all_routes.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:pafcosta/helpers/strean_cleaner.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import '../model/get_comments_model.dart';
import 'api.dart';

final class GetCommentsRx extends RxResponseInt<CommentsModel> {
  final api = GetCommentsApi.instance;

  GetCommentsRx({required super.empty, required super.dataFetcher});

  ValueStream<CommentsModel> get getCommentsRxStream =>
      dataFetcher.stream;

  Future<bool> getCommentsRx({required int id}) async {
    try {
      CommentsModel data = await api.getComments(id: id);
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
 