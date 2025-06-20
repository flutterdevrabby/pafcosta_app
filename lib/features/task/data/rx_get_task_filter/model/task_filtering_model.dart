import 'dart:convert';

class TaskFilteringModel {
  bool? success;
  String? message;
  Data? data;

  TaskFilteringModel({this.success, this.message, this.data});

  TaskFilteringModel copyWith({bool? success, String? message, Data? data}) =>
      TaskFilteringModel(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory TaskFilteringModel.fromRawJson(String str) =>
      TaskFilteringModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TaskFilteringModel.fromJson(Map<String, dynamic> json) =>
      TaskFilteringModel(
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
  String? overallCount;
  double? overallPercentage;
  List<Task>? tasks;

  Data({this.overallCount, this.overallPercentage, this.tasks});

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    overallCount: json["overall_count"],
    overallPercentage: json["overall_percentage"]?.toDouble(),
    tasks:
        json["tasks"] == null
            ? []
            : List<Task>.from(json["tasks"]!.map((x) => Task.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "overall_count": overallCount,
    "overall_percentage": overallPercentage,
    "tasks":
        tasks == null ? [] : List<dynamic>.from(tasks!.map((x) => x.toJson())),
  };
}

class Task {
  int? submissionId;
  String? status;
  ParentTask? parentTask;
  String? description;
  int? userId;
  String? teamName;
  String? taskPoints;
  String? datetimeSubmission;
  DateTime? datetimeModification;
  List<Attachment>? attachments;

  Task({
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

  factory Task.fromRawJson(String str) => Task.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    submissionId: json["submission_id"],
    status: json["status"],
    parentTask:
        json["parent_task"] != null && json["parent_task"] is Map
            ? ParentTask.fromJson(json["parent_task"])
            : null,
    description: json["description"],
    userId: json["user_id"],
    teamName: json["team_name"],
    taskPoints: json["task_points"],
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
    "task_points": taskPoints,
    "datetime_submission": datetimeSubmission,
    "datetime_modification": datetimeModification?.toIso8601String(),
    "attachments":
        attachments == null
            ? []
            : List<dynamic>.from(attachments!.map((x) => x.toJson())),
  };
}

class Attachment {
  String? url;
  String? name;

  Attachment({this.url, this.name});

  Attachment copyWith({String? url, String? name}) =>
      Attachment(url: url ?? this.url, name: name ?? this.name);

  factory Attachment.fromRawJson(String str) =>
      Attachment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Attachment.fromJson(Map<String, dynamic> json) =>
      Attachment(url: json["url"], name: json["name"]);

  Map<String, dynamic> toJson() => {"url": url, "name": name};
}

class ParentTask {
  int? id;
  String? title;
  String? description;

  ParentTask({this.id, this.title, this.description});

  ParentTask copyWith({int? id, String? title, String? description}) =>
      ParentTask(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description ?? this.description,
      );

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
