import 'dart:convert';

class TaskFilteringModel {
  final bool? success;
  final String? message;
  final List<Datum>? data;

  const TaskFilteringModel({
    this.success,
    this.message,
    this.data,
  });

  factory TaskFilteringModel.fromRawJson(String str) =>
      TaskFilteringModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TaskFilteringModel.fromJson(Map<String, dynamic> json) =>
      TaskFilteringModel(
        success: json['success'],
        message: json['message'],
        data: json['data'] == null
            ? null
            : List<Datum>.from(json['data'].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data?.map((x) => x.toJson()).toList(),
      };
}

class Datum {
  final int? submissionId;
  final String? status;
  final ParentTask? parentTask;
  final String? description;
  final int? userId;
  final String? teamName;
  final String? taskPoints;
  final String? datetimeSubmission;
  final DateTime? datetimeModification;
  final List<Attachment>? attachments;

  const Datum({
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

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        submissionId: json['submission_id'],
        status: json['status'],
        parentTask: json['parent_task'] == null
            ? null
            : ParentTask.fromJson(json['parent_task']),
        description: json['description'],
        userId: json['user_id'],
        teamName: json['team_name'],
        taskPoints: json['task_points'],
        datetimeSubmission: json['datetime_submission'],
        datetimeModification: json['datetime_modification'] == null
            ? null
            : DateTime.tryParse(json['datetime_modification']),
        attachments: json['attachments'] == null
            ? null
            : List<Attachment>.from(
                json['attachments'].map((x) => Attachment.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'submission_id': submissionId,
        'status': status,
        'parent_task': parentTask?.toJson(),
        'description': description,
        'user_id': userId,
        'team_name': teamName,
        'task_points': taskPoints,
        'datetime_submission': datetimeSubmission,
        'datetime_modification': datetimeModification?.toIso8601String(),
        'attachments': attachments?.map((x) => x.toJson()).toList(),
      };
}

class ParentTask {
  final int? id;
  final String? title;
  final String? description;

  const ParentTask({
    this.id,
    this.title,
    this.description,
  });

  factory ParentTask.fromRawJson(String str) =>
      ParentTask.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ParentTask.fromJson(Map<String, dynamic> json) => ParentTask(
        id: json['id'],
        title: json['title'],
        description: json['description'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
      };
}

class Attachment {
  final String? url;
  final String? name;

  const Attachment({
    this.url,
    this.name,
  });

  factory Attachment.fromRawJson(String str) =>
      Attachment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Attachment.fromJson(Map<String, dynamic> json) => Attachment(
        url: json['url'],
        name: json['name'],
      );

  Map<String, dynamic> toJson() => {
        'url': url,
        'name': name,
      };
}
