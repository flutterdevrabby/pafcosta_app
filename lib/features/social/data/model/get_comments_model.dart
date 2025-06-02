import 'dart:convert';

class GetCommentsModel {
    final bool? success;
    final String? message;
    final List<Datum>? data;

    GetCommentsModel({
        this.success,
        this.message,
        this.data,
    });

    factory GetCommentsModel.fromRawJson(String str) => GetCommentsModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory GetCommentsModel.fromJson(Map<String, dynamic> json) => GetCommentsModel(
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
    final String? id;
    final String? content;
    final DateTime? createdAt;
    final String? status;
    final int? likesCount;
    final Author? author;

    Datum({
        this.id,
        this.content,
        this.createdAt,
        this.status,
        this.likesCount,
        this.author,
    });

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        content: json["content"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        status: json["status"],
        likesCount: json["likes_count"],
        author: json["author"] == null ? null : Author.fromJson(json["author"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "content": content,
        "created_at": createdAt?.toIso8601String(),
        "status": status,
        "likes_count": likesCount,
        "author": author?.toJson(),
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
