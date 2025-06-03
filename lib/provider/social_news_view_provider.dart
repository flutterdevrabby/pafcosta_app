import 'package:flutter/material.dart';

class SocialNewsViewProvider extends ChangeNotifier {
  // Likes
  final Map<int, bool> _likeMap = {}; // postId -> isLiked

  bool isPostLiked(int postId, bool initialValue) {
    return _likeMap[postId] ?? initialValue;
  }

  void togglePostLike(int postId) {
    final current = _likeMap[postId] ?? false;
    _likeMap[postId] = !current;
    notifyListeners();
  }

  void updatePostLikeState(int postId, bool isLiked) {
    _likeMap[postId] = isLiked;
    notifyListeners();
  }

  // Bookmarks
  final Map<int, bool> _bookmarkMap = {}; // postId -> isBookmarked

  bool isPostBookmarked(int postId, bool initialValue) {
    return _bookmarkMap[postId] ?? initialValue;
  }

  void togglePostBookmark(int postId) {
    final current = _bookmarkMap[postId] ?? false;
    _bookmarkMap[postId] = !current;
    notifyListeners();
  }

  void updatePostBookmarkState(int postId, bool isBookmarked) {
    _bookmarkMap[postId] = isBookmarked;
    notifyListeners();
  }
}
