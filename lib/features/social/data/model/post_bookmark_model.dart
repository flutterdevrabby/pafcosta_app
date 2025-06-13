import 'dart:convert';

class PostFavoriteModel {
    final bool? success;
    final String? message;
    final List<Datum>? data;

    PostFavoriteModel({
        this.success,
        this.message,
        this.data,
    });

    factory PostFavoriteModel.fromRawJson(String str) => PostFavoriteModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory PostFavoriteModel.fromJson(Map<String, dynamic> json) => PostFavoriteModel(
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
    final bool? favorited;
    final int? count;

    Datum({
        this.favorited,
        this.count,
    });

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        favorited: json["favorited"],
        count: json["count"],
    );

    Map<String, dynamic> toJson() => {
        "favorited": favorited,
        "count": count,
    };
}
