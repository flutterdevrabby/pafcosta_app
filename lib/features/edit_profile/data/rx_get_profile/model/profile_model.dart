import 'dart:convert';

class ProfileModel {
    final bool? success;
    final String? message;
    final Data? data;

    ProfileModel({
        this.success,
        this.message,
        this.data,
    });

    factory ProfileModel.fromRawJson(String str) => ProfileModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data?.toJson(),
    };
}

class Data {
    final int? id;
    final String? nif;
    final String? email;
    final String? name;
    final String? avatar;
    final JobPosition? jobPosition;
    final int? yearsInCompany;
    final String? totalPoints;
    final String? currentLevel;
    final String? lastPointsUpdate;

    Data({
        this.id,
        this.nif,
        this.email,
        this.name,
        this.avatar,
        this.jobPosition,
        this.yearsInCompany,
        this.totalPoints,
        this.currentLevel,
        this.lastPointsUpdate,
    });

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        nif: json["nif"],
        email: json["email"],
        name: json["name"],
        avatar: json["avatar"],
        jobPosition: json["job_position"] == null ? null : JobPosition.fromJson(json["job_position"]),
        yearsInCompany: json["years_in_company"],
        totalPoints: json["total_points"],
        currentLevel: json["current_level"],
        lastPointsUpdate: json["last_points_update"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "nif": nif,
        "email": email,
        "name": name,
        "avatar": avatar,
        "job_position": jobPosition?.toJson(),
        "years_in_company": yearsInCompany,
        "total_points": totalPoints,
        "current_level": currentLevel,
        "last_points_update": lastPointsUpdate,
    };
}

class JobPosition {
    final String? id;
    final String? label;

    JobPosition({
        this.id,
        this.label,
    });

    factory JobPosition.fromRawJson(String str) => JobPosition.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory JobPosition.fromJson(Map<String, dynamic> json) => JobPosition(
        id: json["id"],
        label: json["label"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "label": label,
    };
}
