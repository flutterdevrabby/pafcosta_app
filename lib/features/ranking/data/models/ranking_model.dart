import 'dart:convert';

class RankingLevelModel {
    bool? success;
    String? message;
    Data? data;

    RankingLevelModel({
        this.success,
        this.message,
        this.data,
    });

    RankingLevelModel copyWith({
        bool? success,
        String? message,
        Data? data,
    }) => 
        RankingLevelModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
        );

    factory RankingLevelModel.fromRawJson(String str) => RankingLevelModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory RankingLevelModel.fromJson(Map<String, dynamic> json) => RankingLevelModel(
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
    UserRanking? userRanking;
    String? totalActiveUsers;
    int? usersInLevel;
    List<GlobalLevelsDistribution>? globalLevelsDistribution;

    Data({
        this.userRanking,
        this.totalActiveUsers,
        this.usersInLevel,
        this.globalLevelsDistribution,
    });

    Data copyWith({
        UserRanking? userRanking,
        String? totalActiveUsers,
        int? usersInLevel,
        List<GlobalLevelsDistribution>? globalLevelsDistribution,
    }) => 
        Data(
            userRanking: userRanking ?? this.userRanking,
            totalActiveUsers: totalActiveUsers ?? this.totalActiveUsers,
            usersInLevel: usersInLevel ?? this.usersInLevel,
            globalLevelsDistribution: globalLevelsDistribution ?? this.globalLevelsDistribution,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        userRanking: json["user_ranking"] == null ? null : UserRanking.fromJson(json["user_ranking"]),
        totalActiveUsers: json["total_active_users"],
        usersInLevel: json["users_in_level"],
        globalLevelsDistribution: json["global_levels_distribution"] == null ? [] : List<GlobalLevelsDistribution>.from(json["global_levels_distribution"]!.map((x) => GlobalLevelsDistribution.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "user_ranking": userRanking?.toJson(),
        "total_active_users": totalActiveUsers,
        "users_in_level": usersInLevel,
        "global_levels_distribution": globalLevelsDistribution == null ? [] : List<dynamic>.from(globalLevelsDistribution!.map((x) => x.toJson())),
    };
}

class GlobalLevelsDistribution {
    String? level;
    String? minPoints;
    String? maxPoints;
    num? userCount;
    num? avgPointsInLevel;
    num? maxPointsInLevel;
    num? minPointsInLevel;

    GlobalLevelsDistribution({
        this.level,
        this.minPoints,
        this.maxPoints,
        this.userCount,
        this.avgPointsInLevel,
        this.maxPointsInLevel,
        this.minPointsInLevel,
    });

    GlobalLevelsDistribution copyWith({
        String? level,
        String? minPoints,
        String? maxPoints,
        num? userCount,
        num? avgPointsInLevel,
        num? maxPointsInLevel,
        num? minPointsInLevel,
    }) => 
        GlobalLevelsDistribution(
            level: level ?? this.level,
            minPoints: minPoints ?? this.minPoints,
            maxPoints: maxPoints ?? this.maxPoints,
            userCount: userCount ?? this.userCount,
            avgPointsInLevel: avgPointsInLevel ?? this.avgPointsInLevel,
            maxPointsInLevel: maxPointsInLevel ?? this.maxPointsInLevel,
            minPointsInLevel: minPointsInLevel ?? this.minPointsInLevel,
        );

    factory GlobalLevelsDistribution.fromRawJson(String str) => GlobalLevelsDistribution.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory GlobalLevelsDistribution.fromJson(Map<String, dynamic> json) => GlobalLevelsDistribution(
        level: json["level"],
        minPoints: json["min_points"],
        maxPoints: json["max_points"],
        userCount: json["user_count"],
        avgPointsInLevel: json["avg_points_in_level"],
        maxPointsInLevel: json["max_points_in_level"],
        minPointsInLevel: json["min_points_in_level"],
    );

    Map<String, dynamic> toJson() => {
        "level": level,
        "min_points": minPoints,
        "max_points": maxPoints,
        "user_count": userCount,
        "avg_points_in_level": avgPointsInLevel,
        "max_points_in_level": maxPointsInLevel,
        "min_points_in_level": minPointsInLevel,
    };
}

class UserRanking {
    String? userId;
    String? name;
    String? avatarUrl;
    String? totalUserPoints;
    String? currentUserLevel;
    String? userRankingPosition;
    DateTime? lastUpdate;

    UserRanking({
        this.userId,
        this.name,
        this.avatarUrl,
        this.totalUserPoints,
        this.currentUserLevel,
        this.userRankingPosition,
        this.lastUpdate,
    });

    UserRanking copyWith({
        String? userId,
        String? name,
        String? avatarUrl,
        String? totalUserPoints,
        String? currentUserLevel,
        String? userRankingPosition,
        DateTime? lastUpdate,
    }) => 
        UserRanking(
            userId: userId ?? this.userId,
            name: name ?? this.name,
            avatarUrl: avatarUrl ?? this.avatarUrl,
            totalUserPoints: totalUserPoints ?? this.totalUserPoints,
            currentUserLevel: currentUserLevel ?? this.currentUserLevel,
            userRankingPosition: userRankingPosition ?? this.userRankingPosition,
            lastUpdate: lastUpdate ?? this.lastUpdate,
        );

    factory UserRanking.fromRawJson(String str) => UserRanking.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory UserRanking.fromJson(Map<String, dynamic> json) => UserRanking(
        userId: json["user_id"],
        name: json["name"],
        avatarUrl: json["avatar_url"],
        totalUserPoints: json["total_user_points"],
        currentUserLevel: json["current_user_level"],
        userRankingPosition: json["user_ranking_position"],
        lastUpdate: json["last_update"] == null ? null : DateTime.parse(json["last_update"]),
    );

    Map<String, dynamic> toJson() => {
        "user_id": userId,
        "name": name,
        "avatar_url": avatarUrl,
        "total_user_points": totalUserPoints,
        "current_user_level": currentUserLevel,
        "user_ranking_position": userRankingPosition,
        "last_update": lastUpdate?.toIso8601String(),
    };
}
