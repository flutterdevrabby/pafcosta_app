import 'dart:convert';

class ProfileModel {
  bool? success;
  String? message;
  Data? data;

  ProfileModel({this.success, this.message, this.data});

  ProfileModel copyWith({bool? success, String? message, Data? data}) =>
      ProfileModel(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory ProfileModel.fromRawJson(String str) =>
      ProfileModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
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
  int? userId;
  String? name;
  String? email;
  JobPosition? jobPosition;
  int? yearsInCompany;
  String? profileImage;

  Data({
    this.userId,
    this.name,
    this.email,
    this.jobPosition,
    this.yearsInCompany,
    this.profileImage,
  });

  Data copyWith({
    int? userId,
    String? name,
    String? email,
    JobPosition? jobPosition,
    int? yearsInCompany,
    String? profileImage,
  }) => Data(
    userId: userId ?? this.userId,
    name: name ?? this.name,
    email: email ?? this.email,
    jobPosition: jobPosition ?? this.jobPosition,
    yearsInCompany: yearsInCompany ?? this.yearsInCompany,
    profileImage: profileImage ?? this.profileImage,
  );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    userId: json["user_id"],
    name: json["name"],
    email: json["email"],
    jobPosition:
        json["job_position"] == null
            ? null
            : JobPosition.fromJson(json["job_position"]),
    yearsInCompany: json["years_in_company"],
    profileImage: json["profile_image"],
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "name": name,
    "email": email,
    "job_position": jobPosition?.toJson(),
    "years_in_company": yearsInCompany,
    "profile_image": profileImage,
  };
}

class JobPosition {
  String? id;
  String? label;

  JobPosition({this.id, this.label});

  JobPosition copyWith({String? id, String? label}) =>
      JobPosition(id: id ?? this.id, label: label ?? this.label);

  factory JobPosition.fromRawJson(String str) =>
      JobPosition.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory JobPosition.fromJson(Map<String, dynamic> json) =>
      JobPosition(id: json["id"], label: json["label"]);

  Map<String, dynamic> toJson() => {"id": id, "label": label};
}
