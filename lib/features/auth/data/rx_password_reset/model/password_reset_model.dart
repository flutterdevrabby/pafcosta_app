import 'dart:convert';

class PasswordResetModel {
    bool? success;
    String? message;
    Data? data;

    PasswordResetModel({
        this.success,
        this.message,
        this.data,
    });

    PasswordResetModel copyWith({
        bool? success,
        String? message,
        Data? data,
    }) => 
        PasswordResetModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
        );

    factory PasswordResetModel.fromRawJson(String str) => PasswordResetModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory PasswordResetModel.fromJson(Map<String, dynamic> json) => PasswordResetModel(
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
    String? email;
    int? expiresIn;
    String? tempCode;

    Data({
        this.email,
        this.expiresIn,
        this.tempCode,
    });

    Data copyWith({
        String? email,
        int? expiresIn,
        String? tempCode,
    }) => 
        Data(
            email: email ?? this.email,
            expiresIn: expiresIn ?? this.expiresIn,
            tempCode: tempCode ?? this.tempCode,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        email: json["email"],
        expiresIn: json["expires_in"],
        tempCode: json["temp_code"],
    );

    Map<String, dynamic> toJson() => {
        "email": email,
        "expires_in": expiresIn,
        "temp_code": tempCode,
    };
}
