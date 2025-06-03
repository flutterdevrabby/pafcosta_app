import 'dart:convert';

class GetBookmarkModel {
    final bool? success;
    final String? message;
    final List<Datum>? data;

    GetBookmarkModel({
        this.success,
        this.message,
        this.data,
    });

    factory GetBookmarkModel.fromRawJson(String str) => GetBookmarkModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory GetBookmarkModel.fromJson(Map<String, dynamic> json) => GetBookmarkModel(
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
    final int? postId;
    final String? content;
    final String? image;

    Datum({
        this.postId,
        this.content,
        this.image,
    });

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        postId: json["post_id"],
        content: json["content"],
        image: json["image"],
    );

    Map<String, dynamic> toJson() => {
        "post_id": postId,
        "content": content,
        "image": image,
    };
}
