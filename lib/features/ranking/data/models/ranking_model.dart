import 'dart:convert';

class RankingLevelModel {
    final bool? success;
    final String? message;
    final List<Datum>? data;

    RankingLevelModel({
        this.success,
        this.message,
        this.data,
    });

    factory RankingLevelModel.fromRawJson(String str) => RankingLevelModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory RankingLevelModel.fromJson(Map<String, dynamic> json) => RankingLevelModel(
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
    final String? name;
    final String? minPoints;
    final String? maxPoints;

    Datum({
        this.name,
        this.minPoints,
        this.maxPoints,
    });

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        name: json["name"],
        minPoints: json["min_points"],
        maxPoints: json["max_points"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "min_points": minPoints,
        "max_points": maxPoints,
    };
}
