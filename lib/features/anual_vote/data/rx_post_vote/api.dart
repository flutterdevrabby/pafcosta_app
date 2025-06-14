import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';


final class PostVoteApi {
  static final PostVoteApi _singleton = PostVoteApi._internal();
  PostVoteApi._internal();
  static PostVoteApi get instance => _singleton;

  Future<Map> postVoteApi({
    required int votingId,
    required int voteUserId,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "voting_id": votingId,
        "vote_for_user_id": voteUserId,
      });

      Response response = await postHttp(Endpoints.addVote(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map data = json.decode(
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
