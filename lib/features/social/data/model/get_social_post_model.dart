import 'dart:convert';

class GetSocialPostModel {
    final int? id;
    final String? title;
    final String? content;
    final String? status;
    final String? featuredImage;
    final List<String>? images;
    final int? likes;
    final bool? currentUserLiked;
    final bool? currentUserFavorited;
    final int? commentsCount;
    final Author? author;
    final DateTime? createdAt;

    GetSocialPostModel({
        this.id,
        this.title,
        this.content,
        this.status,
        this.featuredImage,
        this.images,
        this.likes,
        this.currentUserLiked,
        this.currentUserFavorited,
        this.commentsCount,
        this.author,
        this.createdAt,
    });

    factory GetSocialPostModel.fromRawJson(String str) => GetSocialPostModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory GetSocialPostModel.fromJson(Map<String, dynamic> json) => GetSocialPostModel(
        id: json["id"],
        title: json["title"],
        content: json["content"],
        status: json["status"],
        featuredImage: json["featured_image"],
        images: json["images"] == null ? [] : List<String>.from(json["images"]!.map((x) => x)),
        likes: json["likes"],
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
