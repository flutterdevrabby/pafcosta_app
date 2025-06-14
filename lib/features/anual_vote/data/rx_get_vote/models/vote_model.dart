import 'dart:convert';

class VoteModel {
    bool? success;
    String? message;
    List<Datum>? data;

    VoteModel({
        this.success,
        this.message,
        this.data,
    });

    VoteModel copyWith({
        bool? success,
        String? message,
        List<Datum>? data,
    }) => 
        VoteModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
        );

    factory VoteModel.fromRawJson(String str) => VoteModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory VoteModel.fromJson(Map<String, dynamic> json) => VoteModel(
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
    int? id;
    String? title;
    bool? isExcellence;
    List<User>? users;
    String? start;
    String? end;
    bool? isOpen;

    Datum({
        this.id,
        this.title,
        this.isExcellence,
        this.users,
        this.start,
        this.end,
        this.isOpen,
    });

    Datum copyWith({
        int? id,
        String? title,
        bool? isExcellence,
        List<User>? users,
        String? start,
        String? end,
        bool? isOpen,
    }) => 
        Datum(
            id: id ?? this.id,
            title: title ?? this.title,
            isExcellence: isExcellence ?? this.isExcellence,
            users: users ?? this.users,
            start: start ?? this.start,
            end: end ?? this.end,
            isOpen: isOpen ?? this.isOpen,
        );

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        title: json["title"],
        isExcellence: json["is_excellence"],
        users: json["users"] == null ? [] : List<User>.from(json["users"]!.map((x) => User.fromJson(x))),
        start: json["start"],
        end: json["end"],
        isOpen: json["is_open"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "is_excellence": isExcellence,
        "users": users == null ? [] : List<dynamic>.from(users!.map((x) => x.toJson())),
        "start": start,
        "end": end,
        "is_open": isOpen,
    };
}

class User {
    int? id;
    String? name;
    dynamic jobPositionLabel;
    String? avatar;

    User({
        this.id,
        this.name,
        this.jobPositionLabel,
        this.avatar,
    });

    User copyWith({
        int? id,
        String? name,
        dynamic jobPositionLabel,
        String? avatar,
    }) => 
        User(
            id: id ?? this.id,
            name: name ?? this.name,
            jobPositionLabel: jobPositionLabel ?? this.jobPositionLabel,
            avatar: avatar ?? this.avatar,
        );

    factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        jobPositionLabel: json["job_position_label"],
        avatar: json["avatar"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "job_position_label": jobPositionLabel,
        "avatar": avatar,
    };
}
