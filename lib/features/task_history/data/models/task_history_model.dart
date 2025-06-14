import 'dart:convert';

class TaskHistoryModel {
  bool? success;
  String? message;
  List<Datum>? data;

  TaskHistoryModel({
    this.success,
    this.message,
    this.data,
  });

  TaskHistoryModel copyWith({
    bool? success,
    String? message,
    List<Datum>? data,
  }) =>
      TaskHistoryModel(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory TaskHistoryModel.fromRawJson(String str) =>
      TaskHistoryModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TaskHistoryModel.fromJson(Map<String, dynamic> json) =>
      TaskHistoryModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null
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
  int? submissionId;
  String? status; 
  ParentTaskClass? parentTask;
  String? description;
  int? userId;
  String? teamName;
  String? taskPoints;
  String? datetimeSubmission;
  DateTime? datetimeModification;
  List<Attachment>? attachments;

  Datum({
    this.submissionId,
    this.status,
    this.parentTask,
    this.description,
    this.userId,
    this.teamName,
    this.taskPoints,
    this.datetimeSubmission,
    this.datetimeModification,
    this.attachments,
  });

  Datum copyWith({
    int? submissionId,
    String? status,
    ParentTaskClass? parentTask,
    String? description,
    int? userId,
    String? teamName,
    String? taskPoints,
    String? datetimeSubmission,
    DateTime? datetimeModification,
    List<Attachment>? attachments,
  }) =>
      Datum(
        submissionId: submissionId ?? this.submissionId,
        status: status ?? this.status,
        parentTask: parentTask ?? this.parentTask,
        description: description ?? this.description,
        userId: userId ?? this.userId,
        teamName: teamName ?? this.teamName,
        taskPoints: taskPoints ?? this.taskPoints,
        datetimeSubmission: datetimeSubmission ?? this.datetimeSubmission,
        datetimeModification:
            datetimeModification ?? this.datetimeModification,
        attachments: attachments ?? this.attachments,
      );

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        submissionId: json["submission_id"],
        status: json["status"],
        parentTask: json["parent_task"],
        description: json["description"],
        userId: json["user_id"],
        teamName: json["team_name"],
        taskPoints: json["task_points"],
        datetimeSubmission: json["datetime_submission"],
        datetimeModification: json["datetime_modification"] == null
            ? null
            : DateTime.parse(json["datetime_modification"]),
        attachments: json["attachments"] == null
            ? []
            : List<Attachment>.from(
                json["attachments"]!.map((x) => Attachment.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "submission_id": submissionId,
        "status": status,
        "parent_task": parentTask,
        "description": description,
        "user_id": userId,
        "team_name": teamName,
        "task_points": taskPoints,
        "datetime_submission": datetimeSubmission,
        "datetime_modification": datetimeModification?.toIso8601String(),
        "attachments": attachments == null
            ? []
            : List<dynamic>.from(attachments!.map((x) => x.toJson())),
      };
}

class Attachment {
  String? url;
  String? name;

  Attachment({
    this.url,
    this.name,
  });

  Attachment copyWith({
    String? url,
    String? name,
  }) =>
      Attachment(
        url: url ?? this.url,
        name: name ?? this.name,
      );

  factory Attachment.fromRawJson(String str) =>
      Attachment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Attachment.fromJson(Map<String, dynamic> json) => Attachment(
        url: json["url"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "url": url,
        "name": name,
      };
}

class ParentTaskClass {
  int? id;
  String? title;
  String? description;

  ParentTaskClass({
    this.id,
    this.title,
    this.description,
  });

  ParentTaskClass copyWith({
    int? id,
    String? title,
    String? description,
  }) =>
      ParentTaskClass(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description ?? this.description,
      );

  factory ParentTaskClass.fromRawJson(String str) =>
      ParentTaskClass.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ParentTaskClass.fromJson(Map<String, dynamic> json) =>
      ParentTaskClass(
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
