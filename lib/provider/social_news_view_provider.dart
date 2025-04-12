import 'package:flutter/material.dart';

class SocialNewsViewProvider extends ChangeNotifier {
  //Favorite
  Set<int> isFavorite = {};

  void toogleUpdateFavorite(int index) {
    if (isFavorite.contains(index)) {
      isFavorite.remove(index);
    } else {
      isFavorite.add(index);
    }
    notifyListeners();
  }

  // Bookmarked
  Set<int> isBookmark = {};

  void toogleUpdateBookmark(int index) {
    if (isBookmark.contains(index)) {
      isBookmark.remove(index);
    } else {
      isBookmark.add(index);
    }
    notifyListeners();
  }
}
