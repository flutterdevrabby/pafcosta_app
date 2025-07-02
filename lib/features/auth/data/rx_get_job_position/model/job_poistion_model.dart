import 'dart:convert';

class JobPostionModel {
    bool? success;
    String? message;
    List<Datum>? data;

    JobPostionModel({
        this.success,
        this.message,
        this.data,
    });

    JobPostionModel copyWith({
        bool? success,
        String? message,
        List<Datum>? data,
    }) => 
        JobPostionModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
        );

    factory JobPostionModel.fromRawJson(String str) => JobPostionModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory JobPostionModel.fromJson(Map<String, dynamic> json) => JobPostionModel(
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
    Label? label;

    Datum({
        this.id,
        this.label,
    });

    Datum copyWith({
        int? id,
        Label? label,
    }) => 
        Datum(
            id: id ?? this.id,
            label: label ?? this.label,
        );

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        label: json["label"] == null ? null : Label.fromJson(json["label"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "label": label?.toJson(),
    };
}

class Label {
    String? value;
    String? label;

    Label({
        this.value,
        this.label,
    });

    Label copyWith({
        String? value,
        String? label,
    }) => 
        Label(
            value: value ?? this.value,
            label: label ?? this.label,
        );

    factory Label.fromRawJson(String str) => Label.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Label.fromJson(Map<String, dynamic> json) => Label(
        value: json["value"],
        label: json["label"],
    );

    Map<String, dynamic> toJson() => {
        "value": value,
        "label": label,
    };
}
