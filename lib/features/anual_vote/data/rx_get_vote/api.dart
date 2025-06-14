import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import 'models/vote_model.dart';


final class GetVoteAPi {
  static final GetVoteAPi _singleton = GetVoteAPi._internal();
  GetVoteAPi._internal();
  static GetVoteAPi get instance => _singleton;

  Future<VoteModel> getVote() async {
    try {
      Response response = await getHttp(Endpoints.getVote());
      if (response.statusCode == 200 || response.statusCode == 201) {
        VoteModel data = VoteModel.fromRawJson(
          json.encode(response.data),
        );
        return data;
      } else {
        // Handle non-200 status code errors
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors
      rethrow;
    }
  }
}
