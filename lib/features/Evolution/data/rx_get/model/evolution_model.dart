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
    final User? user;
    final CurrentLevel? currentLevel;
    final PointsData? pointsData;
    final List<AvailableTask>? availableTasks;
    final List<RewardRequirement>? rewardRequirements;
    final List<AchievementsHistory>? achievementsHistory;

    Data({
        this.user,
        this.currentLevel,
        this.pointsData,
        this.availableTasks,
        this.rewardRequirements,
        this.achievementsHistory,
    });

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        currentLevel: json["current_level"] == null ? null : CurrentLevel.fromJson(json["current_level"]),
        pointsData: json["points_data"] == null ? null : PointsData.fromJson(json["points_data"]),
        availableTasks: json["available_tasks"] == null ? [] : List<AvailableTask>.from(json["available_tasks"]!.map((x) => AvailableTask.fromJson(x))),
        rewardRequirements: json["reward_requirements"] == null ? [] : List<RewardRequirement>.from(json["reward_requirements"]!.map((x) => RewardRequirement.fromJson(x))),
        achievementsHistory: json["achievements_history"] == null ? [] : List<AchievementsHistory>.from(json["achievements_history"]!.map((x) => AchievementsHistory.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "user": user?.toJson(),
        "current_level": currentLevel?.toJson(),
        "points_data": pointsData?.toJson(),
        "available_tasks": availableTasks == null ? [] : List<dynamic>.from(availableTasks!.map((x) => x.toJson())),
        "reward_requirements": rewardRequirements == null ? [] : List<dynamic>.from(rewardRequirements!.map((x) => x.toJson())),
        "achievements_history": achievementsHistory == null ? [] : List<dynamic>.from(achievementsHistory!.map((x) => x.toJson())),
    };
}

class AchievementsHistory {
    final String? title;
    final String? date;
    final String? imageUrl;

    AchievementsHistory({
        this.title,
        this.date,
        this.imageUrl,
    });

    factory AchievementsHistory.fromRawJson(String str) => AchievementsHistory.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory AchievementsHistory.fromJson(Map<String, dynamic> json) => AchievementsHistory(
        title: json["title"],
        date: json["date"],
        imageUrl: json["image_url"],
    );

    Map<String, dynamic> toJson() => {
        "title": title,
        "date": date,
        "image_url": imageUrl,
    };
}

class AvailableTask {
    final int? id;
    final String? title;
    final String? description;
    final double? points;
    final int? extraPoints;
    final bool? extraPointsActive;
    final String? level;
    final DateTime? datetimeCreation;

    AvailableTask({
        this.id,
        this.title,
        this.description,
        this.points,
        this.extraPoints,
        this.extraPointsActive,
        this.level,
        this.datetimeCreation,
    });

    factory AvailableTask.fromRawJson(String str) => AvailableTask.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory AvailableTask.fromJson(Map<String, dynamic> json) => AvailableTask(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        points: json["points"]?.toDouble(),
        extraPoints: json["extra_points"],
        extraPointsActive: json["extra_points_active"],
        level: json["level"],
        datetimeCreation: json["datetime_creation"] == null ? null : DateTime.parse(json["datetime_creation"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "points": points,
        "extra_points": extraPoints,
        "extra_points_active": extraPointsActive,
        "level": level,
        "datetime_creation": datetimeCreation?.toIso8601String(),
    };
}

class CurrentLevel {
    final String? name;
    final String? badge;
    final String? pointsToNextLevel;

    CurrentLevel({
        this.name,
        this.badge,
        this.pointsToNextLevel,
    });

    factory CurrentLevel.fromRawJson(String str) => CurrentLevel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory CurrentLevel.fromJson(Map<String, dynamic> json) => CurrentLevel(
        name: json["name"],
        badge: json["badge"],
        pointsToNextLevel: json["points_to_next_level"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "badge": badge,
        "points_to_next_level": pointsToNextLevel,
    };
}

class PointsData {
    final String? evolutionDate;
    final String? pointsAtDate;
    final double? progressPercentage;
    final String? nextLevel;

    PointsData({
        this.evolutionDate,
        this.pointsAtDate,
        this.progressPercentage,
        this.nextLevel,
    });

    factory PointsData.fromRawJson(String str) => PointsData.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory PointsData.fromJson(Map<String, dynamic> json) => PointsData(
        evolutionDate: json["evolution_date"],
        pointsAtDate: json["points_at_date"],
        progressPercentage: json["progress_percentage"]?.toDouble(),
        nextLevel: json["next_level"],
    );

    Map<String, dynamic> toJson() => {
        "evolution_date": evolutionDate,
        "points_at_date": pointsAtDate,
        "progress_percentage": progressPercentage,
        "next_level": nextLevel,
    };
}

class RewardRequirement {
    final String? title;
    final String? description;

    RewardRequirement({
        this.title,
        this.description,
    });

    factory RewardRequirement.fromRawJson(String str) => RewardRequirement.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory RewardRequirement.fromJson(Map<String, dynamic> json) => RewardRequirement(
        title: json["title"],
        description: json["description"],
    );

    Map<String, dynamic> toJson() => {
        "title": title,
        "description": description,
    };
}

class User {
    final String? id;
    final String? name;

    User({
        this.id,
        this.name,
    });

    factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
    };
}
