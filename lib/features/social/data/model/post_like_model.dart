/* import 'dart:convert';

class PostLikeModel {
    final bool? success;
    final String? message;
    final List<Datum>? data;

    PostLikeModel({
        this.success,
        this.message,
        this.data,
    });

    factory PostLikeModel.fromRawJson(String str) => PostLikeModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory PostLikeModel.fromJson(Map<String, dynamic> json) => PostLikeModel(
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
    final bool? liked;
    final int? count;

    Datum({
        this.liked,
        this.count,
    });

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        liked: json["liked"],
        count: json["count"],
    );

    Map<String, dynamic> toJson() => {
        "liked": liked,
        "count": count,
    };
}
 */