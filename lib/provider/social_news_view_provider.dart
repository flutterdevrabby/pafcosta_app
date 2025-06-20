import 'package:flutter/material.dart';

import '../networks/api_acess.dart';

class SocialNewsViewProvider extends ChangeNotifier {
  //final List<GetSocialPostList> data = [];

  Set<int> isLikeList = {};

  //List<GetSocialPostList> isLikeList = [];

  void toogleLikeUpdate(int postId) {
    if (isLikeList.contains(postId)) {
      isLikeList.remove(postId);
      postLikeRxObj.postLikeRx(id: postId);
    } else {
      postLikeRxObj.postLikeRx(id: postId);
      isLikeList.add(postId);
    }
    notifyListeners();
  }
}
