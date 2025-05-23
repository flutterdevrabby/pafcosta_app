import 'dart:convert';

class HistoryTaskModel {
  final bool? success;
  final String? message;
  final List<Datum>? data;

  HistoryTaskModel({this.success, this.message, this.data});

  factory HistoryTaskModel.fromRawJson(String str) =>
      HistoryTaskModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory HistoryTaskModel.fromJson(Map<String, dynamic> json) =>
      HistoryTaskModel(
        success: json["success"],
        message: json["message"],
        data:
            json["data"] == null
                ? []
                : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data":
        data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  final int? submissionId;
  final String? status;
  final ParentTask? parentTask;
  final String? description;
  final int? userId;
  final String? teamName;
  final String? basePoints;
  final String? extraPoints;
  final int? totalPointsApproved;
  final String? datetimeSubmission;
  final DateTime? datetimeModification;
  final List<Attachment>? attachments;

  Datum({
    this.submissionId,
    this.status,
    this.parentTask,
    this.description,
    this.userId,
    this.teamName,
    this.basePoints,
    this.extraPoints,
    this.totalPointsApproved,
    this.datetimeSubmission,
    this.datetimeModification,
    this.attachments,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    submissionId: json["submission_id"],
    status: json["status"],
    parentTask:
        json["parent_task"] == null
            ? null
            : ParentTask.fromJson(json["parent_task"]),
    description: json["description"],
    userId: json["user_id"],
    teamName: json["team_name"],
    basePoints: json["base_points"],
    extraPoints: json["extra_points"],
    totalPointsApproved: json["total_points_approved"],
    datetimeSubmission: json["datetime_submission"],
    datetimeModification:
        json["datetime_modification"] == null
            ? null
            : DateTime.parse(json["datetime_modification"]),
    attachments:
        json["attachments"] == null
            ? []
            : List<Attachment>.from(
              json["attachments"]!.map((x) => Attachment.fromJson(x)),
            ),
  );

  Map<String, dynamic> toJson() => {
    "submission_id": submissionId,
    "status": status,
    "parent_task": parentTask?.toJson(),
    "description": description,
    "user_id": userId,
    "team_name": teamName,
    "base_points": basePoints,
    "extra_points": extraPoints,
    "total_points_approved": totalPointsApproved,
    "datetime_submission": datetimeSubmission,
    "datetime_modification": datetimeModification?.toIso8601String(),
    "attachments":
        attachments == null
            ? []
            : List<dynamic>.from(attachments!.map((x) => x.toJson())),
  };
}

class Attachment {
  final String? url;
  final String? name;

  Attachment({this.url, this.name});

  factory Attachment.fromRawJson(String str) =>
      Attachment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Attachment.fromJson(Map<String, dynamic> json) =>
      Attachment(url: json["url"], name: json["name"]);

  Map<String, dynamic> toJson() => {"url": url, "name": name};
}

class ParentTask {
  final int? id;
  final String? title;
  final String? description;

  ParentTask({this.id, this.title, this.description});

  factory ParentTask.fromRawJson(String str) =>
      ParentTask.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ParentTask.fromJson(Map<String, dynamic> json) => ParentTask(
    id: json["id"],
    title: json["title"],
    description: json["description"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
  };
}
