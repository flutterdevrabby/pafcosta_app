import 'dart:convert';

class LogoutModel {
    bool? success;
    String? message;
    Data? data;

    LogoutModel({
        this.success,
        this.message,
        this.data,
    });

    LogoutModel copyWith({
        bool? success,
        String? message,
        Data? data,
    }) => 
        LogoutModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
        );

    factory LogoutModel.fromRawJson(String str) => LogoutModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory LogoutModel.fromJson(Map<String, dynamic> json) => LogoutModel(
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
    int? userId;
    bool? tokenInvalidated;
    int? invalidatedAt;
    String? userLogin;
    String? userEmail;

    Data({
        this.userId,
        this.tokenInvalidated,
        this.invalidatedAt,
        this.userLogin,
        this.userEmail,
    });

    Data copyWith({
        int? userId,
        bool? tokenInvalidated,
        int? invalidatedAt,
        String? userLogin,
        String? userEmail,
    }) => 
        Data(
            userId: userId ?? this.userId,
            tokenInvalidated: tokenInvalidated ?? this.tokenInvalidated,
            invalidatedAt: invalidatedAt ?? this.invalidatedAt,
            userLogin: userLogin ?? this.userLogin,
            userEmail: userEmail ?? this.userEmail,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        userId: json["user_id"],
        tokenInvalidated: json["token_invalidated"],
        invalidatedAt: json["invalidated_at"],
        userLogin: json["user_login"],
        userEmail: json["user_email"],
    );

    Map<String, dynamic> toJson() => {
        "user_id": userId,
        "token_invalidated": tokenInvalidated,
        "invalidated_at": invalidatedAt,
        "user_login": userLogin,
        "user_email": userEmail,
    };
}
