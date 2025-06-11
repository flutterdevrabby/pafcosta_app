import 'dart:convert';

class EvoluationModel1Y {
    bool? success;
    String? message;
    Data? data;

    EvoluationModel1Y({
        this.success,
        this.message,
        this.data,
    });

    EvoluationModel1Y copyWith({
        bool? success,
        String? message,
        Data? data,
    }) => 
        EvoluationModel1Y(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
        );

    factory EvoluationModel1Y.fromRawJson(String str) => EvoluationModel1Y.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory EvoluationModel1Y.fromJson(Map<String, dynamic> json) => EvoluationModel1Y(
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
    User? user;
    CurrentLevel? currentLevel;
    PointsData? pointsData;
    List<AvailableTask>? availableTasks;
    List<RewardRequirement>? rewardRequirements;
    List<AchievementsHistory>? achievementsHistory;

    Data({
        this.user,
        this.currentLevel,
        this.pointsData,
        this.availableTasks,
        this.rewardRequirements,
        this.achievementsHistory,
    });

    Data copyWith({
        User? user,
        CurrentLevel? currentLevel,
        PointsData? pointsData,
        List<AvailableTask>? availableTasks,
        List<RewardRequirement>? rewardRequirements,
        List<AchievementsHistory>? achievementsHistory,
    }) => 
        Data(
            user: user ?? this.user,
            currentLevel: currentLevel ?? this.currentLevel,
            pointsData: pointsData ?? this.pointsData,
            availableTasks: availableTasks ?? this.availableTasks,
            rewardRequirements: rewardRequirements ?? this.rewardRequirements,
            achievementsHistory: achievementsHistory ?? this.achievementsHistory,
        );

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
    String? title;
    String? date;
    String? imageUrl;

    AchievementsHistory({
        this.title,
        this.date,
        this.imageUrl,
    });

    AchievementsHistory copyWith({
        String? title,
        String? date,
        String? imageUrl,
    }) => 
        AchievementsHistory(
            title: title ?? this.title,
            date: date ?? this.date,
            imageUrl: imageUrl ?? this.imageUrl,
        );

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
    int? id;
    String? title;
    String? description;
    double? points;
    int? extraPoints;
    bool? extraPointsActive;
    String? level;
    DateTime? datetimeCreation;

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

    AvailableTask copyWith({
        int? id,
        String? title,
        String? description,
        double? points,
        int? extraPoints,
        bool? extraPointsActive,
        String? level,
        DateTime? datetimeCreation,
    }) => 
        AvailableTask(
            id: id ?? this.id,
            title: title ?? this.title,
            description: description ?? this.description,
            points: points ?? this.points,
            extraPoints: extraPoints ?? this.extraPoints,
            extraPointsActive: extraPointsActive ?? this.extraPointsActive,
            level: level ?? this.level,
            datetimeCreation: datetimeCreation ?? this.datetimeCreation,
        );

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
    String? name;
    String? badge;
    String? pointsToNextLevel;

    CurrentLevel({
        this.name,
        this.badge,
        this.pointsToNextLevel,
    });

    CurrentLevel copyWith({
        String? name,
        String? badge,
        String? pointsToNextLevel,
    }) => 
        CurrentLevel(
            name: name ?? this.name,
            badge: badge ?? this.badge,
            pointsToNextLevel: pointsToNextLevel ?? this.pointsToNextLevel,
        );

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
    String? evolutionDate;
    String? pointsAtDate;
    double? progressPercentage;
    NextLevel? nextLevel;

    PointsData({
        this.evolutionDate,
        this.pointsAtDate,
        this.progressPercentage,
        this.nextLevel,
    });

    PointsData copyWith({
        String? evolutionDate,
        String? pointsAtDate,
        double? progressPercentage,
        NextLevel? nextLevel,
    }) => 
        PointsData(
            evolutionDate: evolutionDate ?? this.evolutionDate,
            pointsAtDate: pointsAtDate ?? this.pointsAtDate,
            progressPercentage: progressPercentage ?? this.progressPercentage,
            nextLevel: nextLevel ?? this.nextLevel,
        );

    factory PointsData.fromRawJson(String str) => PointsData.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory PointsData.fromJson(Map<String, dynamic> json) => PointsData(
        evolutionDate: json["evolution_date"],
        pointsAtDate: json["points_at_date"],
        progressPercentage: json["progress_percentage"]?.toDouble(),
        nextLevel: json["next_level"] == null ? null : NextLevel.fromJson(json["next_level"]),
    );

    Map<String, dynamic> toJson() => {
        "evolution_date": evolutionDate,
        "points_at_date": pointsAtDate,
        "progress_percentage": progressPercentage,
        "next_level": nextLevel?.toJson(),
    };
}

class NextLevel {
    String? name;
    String? minPoints;

    NextLevel({
        this.name,
        this.minPoints,
    });

    NextLevel copyWith({
        String? name,
        String? minPoints,
    }) => 
        NextLevel(
            name: name ?? this.name,
            minPoints: minPoints ?? this.minPoints,
        );

    factory NextLevel.fromRawJson(String str) => NextLevel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory NextLevel.fromJson(Map<String, dynamic> json) => NextLevel(
        name: json["name"],
        minPoints: json["min_points"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "min_points": minPoints,
    };
}

class RewardRequirement {
    String? title;
    String? description;

    RewardRequirement({
        this.title,
        this.description,
    });

    RewardRequirement copyWith({
        String? title,
        String? description,
    }) => 
        RewardRequirement(
            title: title ?? this.title,
            description: description ?? this.description,
        );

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
    String? id;
    String? name;

    User({
        this.id,
        this.name,
    });

    User copyWith({
        String? id,
        String? name,
    }) => 
        User(
            id: id ?? this.id,
            name: name ?? this.name,
        );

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
