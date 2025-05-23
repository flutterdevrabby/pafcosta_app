import 'dart:convert';

class EvoluationModel {
    final bool? success;
    final String? message;
    final Data? data;

    EvoluationModel({
        this.success,
        this.message,
        this.data,
    });

    factory EvoluationModel.fromRawJson(String str) => EvoluationModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory EvoluationModel.fromJson(Map<String, dynamic> json) => EvoluationModel(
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
    final String? totalPoints;
    final String? currentLevel;
    final String? lastUpdate;
    final int? submittedTasks;
    final int? approvedTasks;

    Data({
        this.totalPoints,
        this.currentLevel,
        this.lastUpdate,
        this.submittedTasks,
        this.approvedTasks,
    });

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        totalPoints: json["total_points"],
        currentLevel: json["current_level"],
        lastUpdate: json["last_update"],
        submittedTasks: json["submitted_tasks"],
        approvedTasks: json["approved_tasks"],
    );

    Map<String, dynamic> toJson() => {
        "total_points": totalPoints,
        "current_level": currentLevel,
        "last_update": lastUpdate,
        "submitted_tasks": submittedTasks,
        "approved_tasks": approvedTasks,
    };
}
