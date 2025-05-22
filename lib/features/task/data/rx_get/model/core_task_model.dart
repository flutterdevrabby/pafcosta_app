import 'dart:convert';

class CoreTaskModel {
    final bool? success;
    final String? message;
    final List<Datum>? data;

    CoreTaskModel({
        this.success,
        this.message,
        this.data,
    });

    factory CoreTaskModel.fromRawJson(String str) => CoreTaskModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory CoreTaskModel.fromJson(Map<String, dynamic> json) => CoreTaskModel(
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
    final String? description;
    final double? points;
    final int? extraPoints;
    final bool? extraPointsActive;
    final String? level;
    final DateTime? datetimeCreation;

    Datum({
        this.id,
        this.title,
        this.description,
        this.points,
        this.extraPoints,
        this.extraPointsActive,
        this.level,
        this.datetimeCreation,
    });

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        points: json["points"]?.toDouble(),
        extraPoints: json["extra_points"],
        extraPointsActive: json["extra_points_active"],
        level: json["level"],
        datetimeCreation: json["datetime_creation"] == null ? null : DateTime.parse(json["datetime_creation"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "points": points,
        "extra_points": extraPoints,
        "extra_points_active": extraPointsActive,
        "level": level,
        "datetime_creation": datetimeCreation?.toIso8601String(),
    };
}
