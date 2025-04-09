import 'package:flutter/material.dart';

class SocialNewsViewProvider extends ChangeNotifier {

  //Favorite
  bool _isFavorite = false;

  bool get isFavorite => _isFavorite;

  void toogleUpdateFavorite() {
    _isFavorite = !_isFavorite;
    notifyListeners();
  }


  // Bookmarked 

  bool _isBookmark = false;

  bool get isBookmark => _isBookmark;

  void toogleUpdateBookmark() {
    _isBookmark = !_isBookmark;
    notifyListeners();
  }
}
