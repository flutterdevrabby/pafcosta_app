import 'dart:convert';

class PostSubmitTaskModel {
    final int? userId;
    final int? taskId;
    final String? teamName;
    final String? description;
    final List<String>? attachments;

    PostSubmitTaskModel({
        this.userId,
        this.taskId,
        this.teamName,
        this.description,
        this.attachments,
    });

    factory PostSubmitTaskModel.fromRawJson(String str) => PostSubmitTaskModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory PostSubmitTaskModel.fromJson(Map<String, dynamic> json) => PostSubmitTaskModel(
        userId: json["user_id"],
        taskId: json["task_id"],
        teamName: json["team_name"],
        description: json["description"],
        attachments: json["attachments"] == null ? [] : List<String>.from(json["attachments"]!.map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "user_id": userId,
        "task_id": taskId,
        "team_name": teamName,
        "description": description,
        "attachments": attachments == null ? [] : List<dynamic>.from(attachments!.map((x) => x)),
    };
}
