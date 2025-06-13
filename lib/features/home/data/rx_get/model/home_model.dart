import 'dart:convert';

class HomeModel {
    bool? success;
    String? message;
    Data? data;

    HomeModel({
        this.success,
        this.message,
        this.data,
    });

    HomeModel copyWith({
        bool? success,
        String? message,
        Data? data,
    }) => 
        HomeModel(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
        );

    factory HomeModel.fromRawJson(String str) => HomeModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory HomeModel.fromJson(Map<String, dynamic> json) => HomeModel(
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
    int? id;
    int? nif;
    String? email;
    String? name;
    String? avatar;
    JobPosition? jobPosition;
    int? yearsInCompany;
    String? totalPoints;
    UserEvolution? userEvolution;
    UserRanking? userRanking;
    List<LatestSocialPost>? latestSocialPosts;

    Data({
        this.id,
        this.nif,
        this.email,
        this.name,
        this.avatar,
        this.jobPosition,
        this.yearsInCompany,
        this.totalPoints,
        this.userEvolution,
        this.userRanking,
        this.latestSocialPosts,
    });

    Data copyWith({
        int? id,
        int? nif,
        String? email,
        String? name,
        String? avatar,
        JobPosition? jobPosition,
        int? yearsInCompany,
        String? totalPoints,
        UserEvolution? userEvolution,
        UserRanking? userRanking,
        List<LatestSocialPost>? latestSocialPosts,
    }) => 
        Data(
            id: id ?? this.id,
            nif: nif ?? this.nif,
            email: email ?? this.email,
            name: name ?? this.name,
            avatar: avatar ?? this.avatar,
            jobPosition: jobPosition ?? this.jobPosition,
            yearsInCompany: yearsInCompany ?? this.yearsInCompany,
            totalPoints: totalPoints ?? this.totalPoints,
            userEvolution: userEvolution ?? this.userEvolution,
            userRanking: userRanking ?? this.userRanking,
            latestSocialPosts: latestSocialPosts ?? this.latestSocialPosts,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        nif: json["nif"],
        email: json["email"],
        name: json["name"],
        avatar: json["avatar"],
        jobPosition: json["job_position"] == null ? null : JobPosition.fromJson(json["job_position"]),
        yearsInCompany: json["years_in_company"],
        totalPoints: json["total_points"],
        userEvolution: json["user_evolution"] == null ? null : UserEvolution.fromJson(json["user_evolution"]),
        userRanking: json["user_ranking"] == null ? null : UserRanking.fromJson(json["user_ranking"]),
        latestSocialPosts: json["latest_social_posts"] == null ? [] : List<LatestSocialPost>.from(json["latest_social_posts"]!.map((x) => LatestSocialPost.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "nif": nif,
        "email": email,
        "name": name,
        "avatar": avatar,
        "job_position": jobPosition?.toJson(),
        "years_in_company": yearsInCompany,
        "total_points": totalPoints,
        "user_evolution": userEvolution?.toJson(),
        "user_ranking": userRanking?.toJson(),
        "latest_social_posts": latestSocialPosts == null ? [] : List<dynamic>.from(latestSocialPosts!.map((x) => x.toJson())),
    };
}

class JobPosition {
    String? id;
    String? label;

    JobPosition({
        this.id,
        this.label,
    });

    JobPosition copyWith({
        String? id,
        String? label,
    }) => 
        JobPosition(
            id: id ?? this.id,
            label: label ?? this.label,
        );

    factory JobPosition.fromRawJson(String str) => JobPosition.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory JobPosition.fromJson(Map<String, dynamic> json) => JobPosition(
        id: json["id"],
        label: json["label"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "label": label,
    };
}

class LatestSocialPost {
    int? id;
    String? title;
    String? content;
    String? status;
    bool? isCompanyPost;
    String? featuredImage;
    List<Images>? images;
    int? likes;
    int? favorites;
    int? commentsCount;
    Author? author;
    DateTime? createdAt;

    LatestSocialPost({
        this.id,
        this.title,
        this.content,
        this.status,
        this.isCompanyPost,
        this.featuredImage,
        this.images,
        this.likes,
        this.favorites,
        this.commentsCount,
        this.author,
        this.createdAt,
    });

    LatestSocialPost copyWith({
        int? id,
        String? title,
        String? content,
        String? status,
        bool? isCompanyPost,
        String? featuredImage,
        List<Images>? images,
        int? likes,
        int? favorites,
        int? commentsCount,
        Author? author,
        DateTime? createdAt,
    }) => 
        LatestSocialPost(
            id: id ?? this.id,
            title: title ?? this.title,
            content: content ?? this.content,
            status: status ?? this.status,
            isCompanyPost: isCompanyPost ?? this.isCompanyPost,
            featuredImage: featuredImage ?? this.featuredImage,
            images: images ?? this.images,
            likes: likes ?? this.likes,
            favorites: favorites ?? this.favorites,
            commentsCount: commentsCount ?? this.commentsCount,
            author: author ?? this.author,
            createdAt: createdAt ?? this.createdAt,
        );

    factory LatestSocialPost.fromRawJson(String str) => LatestSocialPost.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory LatestSocialPost.fromJson(Map<String, dynamic> json) => LatestSocialPost(
        id: json["id"],
        title: json["title"],
        content: json["content"],
        status: json["status"],
        isCompanyPost: json["is_company_post"],
        featuredImage: json["featured_image"],
        images: json["images"] == null ? [] : List<Images>.from(json["images"]!.map((x) => Images.fromJson(x))),
        likes: json["likes"],
        favorites: json["favorites"],
        commentsCount: json["comments_count"],
        author: json["author"] == null ? null : Author.fromJson(json["author"]),
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "content": content,
        "status": status,
        "is_company_post": isCompanyPost,
        "featured_image": featuredImage,
        "images": images == null ? [] : List<dynamic>.from(images!.map((x) => x.toJson())),
        "likes": likes,
        "favorites": favorites,
        "comments_count": commentsCount,
        "author": author?.toJson(),
        "created_at": createdAt?.toIso8601String(),
    };
}

class Author {
    String? id;
    String? name;
    String? designation;
    String? avatar;

    Author({
        this.id,
        this.name,
        this.designation,
        this.avatar,
    });

    Author copyWith({
        String? id,
        String? name,
        String? designation,
        String? avatar,
    }) => 
        Author(
            id: id ?? this.id,
            name: name ?? this.name,
            designation: designation ?? this.designation,
            avatar: avatar ?? this.avatar,
        );

    factory Author.fromRawJson(String str) => Author.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Author.fromJson(Map<String, dynamic> json) => Author(
        id: json["id"],
        name: json["name"],
        designation: json["designation"],
        avatar: json["avatar"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "designation": designation,
        "avatar": avatar,
    };
}

class Images {
    String? imageUrl;
    String? isVideo;

    Images({
        this.imageUrl,
        this.isVideo,
    });

    Images copyWith({
        String? imageUrl,
        String? isVideo,
    }) => 
        Images(
            imageUrl: imageUrl ?? this.imageUrl,
            isVideo: isVideo ?? this.isVideo,
        );

    factory Images.fromRawJson(String str) => Images.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Images.fromJson(Map<String, dynamic> json) => Images(
        imageUrl: json["image_url"],
        isVideo: json["is_video"],
    );

    Map<String, dynamic> toJson() => {
        "image_url": imageUrl,
        "is_video": isVideo,
    };
}

class UserEvolution {
    String? currentLevel;
    String? levelBadge;
    String? pointsToNextLevel;
    String? lastAchievementDate;
    double? progressPercentage;

    UserEvolution({
        this.currentLevel,
        this.levelBadge,
        this.pointsToNextLevel,
        this.lastAchievementDate,
        this.progressPercentage,
    });

    UserEvolution copyWith({
        String? currentLevel,
        String? levelBadge,
        String? pointsToNextLevel,
        String? lastAchievementDate,
        double? progressPercentage,
    }) => 
        UserEvolution(
            currentLevel: currentLevel ?? this.currentLevel,
            levelBadge: levelBadge ?? this.levelBadge,
            pointsToNextLevel: pointsToNextLevel ?? this.pointsToNextLevel,
            lastAchievementDate: lastAchievementDate ?? this.lastAchievementDate,
            progressPercentage: progressPercentage ?? this.progressPercentage,
        );

    factory UserEvolution.fromRawJson(String str) => UserEvolution.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory UserEvolution.fromJson(Map<String, dynamic> json) => UserEvolution(
        currentLevel: json["current_level"],
        levelBadge: json["level_badge"],
        pointsToNextLevel: json["points_to_next_level"],
        lastAchievementDate: json["last_achievement_date"],
        progressPercentage: json["progress_percentage"]?.toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "current_level": currentLevel,
        "level_badge": levelBadge,
        "points_to_next_level": pointsToNextLevel,
        "last_achievement_date": lastAchievementDate,
        "progress_percentage": progressPercentage,
    };
}

class UserRanking {
    String? userRankingPosition;

    UserRanking({
        this.userRankingPosition,
    });

    UserRanking copyWith({
        String? userRankingPosition,
    }) => 
        UserRanking(
            userRankingPosition: userRankingPosition ?? this.userRankingPosition,
        );

    factory UserRanking.fromRawJson(String str) => UserRanking.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory UserRanking.fromJson(Map<String, dynamic> json) => UserRanking(
        userRankingPosition: json["user_ranking_position"],
    );

    Map<String, dynamic> toJson() => {
        "user_ranking_position": userRankingPosition,
    };
}
