import 'package:flutter/material.dart';

import '../features/social/data/model/get_social_post_model.dart';
import '../networks/api_acess.dart';

class SocialNewsViewProvider extends ChangeNotifier {
  final List<GetSocialPostList> data = [];

  Set<int> isLikeList = {};

  void toogleLikeUpdate(int id) {
    if (isLikeList.contains(id)) {
      isLikeList.remove(id);
       postLikeRxObj.postLikeRx(id: id);
    } else {
      postLikeRxObj.postLikeRx(id: id);
      isLikeList.add(id);
    }
    notifyListeners();
  }
}
