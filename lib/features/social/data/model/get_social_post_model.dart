import 'dart:convert';

class GetSocialPostModel {
    final bool? success;
    final String? message;
    final List<Datum>? data;

    GetSocialPostModel({
        this.success,
        this.message,
        this.data,
    });

    factory GetSocialPostModel.fromRawJson(String str) => GetSocialPostModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory GetSocialPostModel.fromJson(Map<String, dynamic> json) => GetSocialPostModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class Datum {
    final int? id;
    final String? title;
    final String? content;
    final String? status;
    final String? featuredImage;
    final List<String>? images;
    final int? likes;
    final int? favorites;
    final bool? currentUserLiked;
    final bool? currentUserFavorited;
    final int? commentsCount;
    final Author? author;
    final DateTime? createdAt;

    Datum({
        this.id,
        this.title,
        this.content,
        this.status,
        this.featuredImage,
        this.images,
        this.likes,
        this.favorites,
        this.currentUserLiked,
        this.currentUserFavorited,
        this.commentsCount,
        this.author,
        this.createdAt,
    });

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        title: json["title"],
        content: json["content"],
        status: json["status"],
        featuredImage: json["featured_image"],
        images: json["images"] == null ? [] : List<String>.from(json["images"]!.map((x) => x)),
        likes: json["likes"],
        favorites: json["favorites"],
        currentUserLiked: json["current_user_liked"],
        currentUserFavorited: json["current_user_favorited"],
        commentsCount: json["comments_count"],
        author: json["author"] == null ? null : Author.fromJson(json["author"]),
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "content": content,
        "status": status,
        "featured_image": featuredImage,
        "images": images == null ? [] : List<dynamic>.from(images!.map((x) => x)),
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
    final String? avatar;

    Author({
        this.id,
        this.name,
        this.avatar,
    });

    factory Author.fromRawJson(String str) => Author.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Author.fromJson(Map<String, dynamic> json) => Author(
        id: json["id"],
        name: json["name"],
        avatar: json["avatar"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "avatar": avatar,
    };
}
