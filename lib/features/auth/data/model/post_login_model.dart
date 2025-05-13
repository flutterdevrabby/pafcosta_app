import 'dart:convert';

class PostLoginModel {
    final bool? success;
    final String? message;
    final Data? data;

    PostLoginModel({
        this.success,
        this.message,
        this.data,
    });

    factory PostLoginModel.fromRawJson(String str) => PostLoginModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory PostLoginModel.fromJson(Map<String, dynamic> json) => PostLoginModel(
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
    final String? token;
    final int? userId;
    final String? userNicename;
    final String? userEmail;
    final String? userDisplayName;
    final List<String>? userRoles;

    Data({
        this.token,
        this.userId,
        this.userNicename,
        this.userEmail,
        this.userDisplayName,
        this.userRoles,
    });

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        token: json["token"],
        userId: json["user_id"],
        userNicename: json["user_nicename"],
        userEmail: json["user_email"],
        userDisplayName: json["user_display_name"],
        userRoles: json["user_roles"] == null ? [] : List<String>.from(json["user_roles"]!.map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "token": token,
        "user_id": userId,
        "user_nicename": userNicename,
        "user_email": userEmail,
        "user_display_name": userDisplayName,
        "user_roles": userRoles == null ? [] : List<dynamic>.from(userRoles!.map((x) => x)),
    };
}
