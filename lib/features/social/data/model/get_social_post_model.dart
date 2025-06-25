import 'dart:convert';

class GetSocialPostModel {
  final bool? success;
  final String? message;
  final List<GetSocialPostList>? data;

  GetSocialPostModel({this.success, this.message, this.data});

  factory GetSocialPostModel.fromRawJson(String str) =>
      GetSocialPostModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetSocialPostModel.fromJson(Map<String, dynamic> json) =>
      GetSocialPostModel(
        success: json["success"],
        message: json["message"],
        data:
            json["data"] == null
                ? []
                : List<GetSocialPostList>.from(
                  json["data"]!.map((x) => GetSocialPostList.fromJson(x)),
                ),
      );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data":
        data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class GetSocialPostList {
  final int? id;
  final String? title;
  final String? content;
  final String? status;
  final String? statusLabel;
  final bool? isCompanyPost;
  final String? featuredImage;
  final List<OnboardImageVideo>? onboardImageVideoList;
  final int? likes;
  final int? favorites;
  final bool? currentUserLiked;
  final bool? currentUserFavorited;
  final int? commentsCount;
  final Author? author;
  final DateTime? createdAt;

  GetSocialPostList({
    this.id,
    this.title,
    this.content,
    this.status,
    this.statusLabel,
    this.isCompanyPost,
    this.featuredImage,
    this.onboardImageVideoList,
    this.likes,
    this.favorites,
    this.currentUserLiked,
    this.currentUserFavorited,
    this.commentsCount,
    this.author,
    this.createdAt,
  });

  factory GetSocialPostList.fromRawJson(String str) =>
      GetSocialPostList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetSocialPostList.fromJson(Map<String, dynamic> json) =>
      GetSocialPostList(
        id: json["id"],
        title: json["title"],
        content: json["content"],
        status: json["status"],
         statusLabel: json["status_label"],
        isCompanyPost: json["is_company_post"],
        featuredImage: json["featured_image"],
        onboardImageVideoList:
            json["images"] == null
                ? []
                : List<OnboardImageVideo>.from(
                  json["images"]!.map((x) => OnboardImageVideo.fromJson(x)),
                ),
        likes: json["likes"],
        favorites: json["favorites"],
        currentUserLiked: json["current_user_liked"],
        currentUserFavorited: json["current_user_favorited"],
        commentsCount: json["comments_count"],
        author: json["author"] == null ? null : Author.fromJson(json["author"]),
        createdAt:
            json["created_at"] == null
                ? null
                : DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "content": content,
    "status": status,
    "status_label": statusLabel,
    "is_company_post": isCompanyPost,
    "featured_image": featuredImage,
    "images":
        onboardImageVideoList == null
            ? []
            : List<dynamic>.from(onboardImageVideoList!.map((x) => x.toJson())),
    "likes": likes,
    "favorites": favorites,
    "current_user_liked": currentUserLiked,
    "current_user_favorited": currentUserFavorited,
    "comments_count": commentsCount,
    "author": author?.toJson(),
    "created_at": createdAt?.toIso8601String(),
  };
}

class Author {
  final String? id;
  final String? name;
  final String? designation;
  final String? avatar;

  Author({this.id, this.name, this.designation, this.avatar});

  factory Author.fromRawJson(String str) => Author.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Author.fromJson(Map<String, dynamic> json) => Author(
    id: json["id"],
    name: json["name"],
    designation: json["designation"],
    avatar: json["avatar"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "designation": designation,
    "avatar": avatar,
  };
}

class OnboardImageVideo {
  final String? imageUrl;
  final String? isVideo;

  OnboardImageVideo({this.imageUrl, this.isVideo});

  factory OnboardImageVideo.fromRawJson(String str) =>
      OnboardImageVideo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OnboardImageVideo.fromJson(Map<String, dynamic> json) =>
      OnboardImageVideo(imageUrl: json["image_url"], isVideo: json["is_video"]);

  Map<String, dynamic> toJson() => {"image_url": imageUrl, "is_video": isVideo};
}
