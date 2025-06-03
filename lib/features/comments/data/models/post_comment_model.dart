import 'dart:convert';

class PostCommentModel {
    final bool? success;
    final Comment? comment;

    PostCommentModel({
        this.success,
        this.comment,
    });

    factory PostCommentModel.fromRawJson(String str) => PostCommentModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory PostCommentModel.fromJson(Map<String, dynamic> json) => PostCommentModel(
        success: json["success"],
        comment: json["comment"] == null ? null : Comment.fromJson(json["comment"]),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "comment": comment?.toJson(),
    };
}

class Comment {
    final String? id;
    final String? content;
    final DateTime? createdAt;
    final String? status;
    final Author? author;
    final int? likesCount;

    Comment({
        this.id,
        this.content,
        this.createdAt,
        this.status,
        this.author,
        this.likesCount,
    });

    factory Comment.fromRawJson(String str) => Comment.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Comment.fromJson(Map<String, dynamic> json) => Comment(
        id: json["id"],
        content: json["content"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        status: json["status"],
        author: json["author"] == null ? null : Author.fromJson(json["author"]),
        likesCount: json["likes_count"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "content": content,
        "created_at": createdAt?.toIso8601String(),
        "status": status,
        "author": author?.toJson(),
        "likes_count": likesCount,
    };
}

class Author {
    final String? id;
    final String? name;
    final String? designation;
    final String? avatar;

    Author({
        this.id,
        this.name,
        this.designation,
        this.avatar,
    });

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
