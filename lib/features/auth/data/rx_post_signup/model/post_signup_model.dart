import 'dart:convert';

class SignupModel {
    bool? success;
    String? message;
    Data? data;

    SignupModel({
        this.success,
        this.message,
        this.data,
    });

    SignupModel copyWith({
        bool? success,
        String? message,
        Data? data,
    }) => 
        SignupModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
        );

    factory SignupModel.fromRawJson(String str) => SignupModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory SignupModel.fromJson(Map<String, dynamic> json) => SignupModel(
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
    String? name;
    String? email;
    int? nif;
    JobPosition? jobPosition;

    Data({
        this.userId,
        this.name,
        this.email,
        this.nif,
        this.jobPosition,
    });

    Data copyWith({
        int? userId,
        String? name,
        String? email,
        int? nif,
        JobPosition? jobPosition,
    }) => 
        Data(
            userId: userId ?? this.userId,
            name: name ?? this.name,
            email: email ?? this.email,
            nif: nif ?? this.nif,
            jobPosition: jobPosition ?? this.jobPosition,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        userId: json["user_id"],
        name: json["name"],
        email: json["email"],
        nif: json["nif"],
        jobPosition: json["job_position"] == null ? null : JobPosition.fromJson(json["job_position"]),
    );

    Map<String, dynamic> toJson() => {
        "user_id": userId,
        "name": name,
        "email": email,
        "nif": nif,
        "job_position": jobPosition?.toJson(),
    };
}

class JobPosition {
    dynamic id;
    String? label;

    JobPosition({
        this.id,
        this.label,
    });

    JobPosition copyWith({
        dynamic id,
        String? label,
    }) => 
        JobPosition(
            id: id ?? this.id,
            label: label ?? this.label,
        );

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
