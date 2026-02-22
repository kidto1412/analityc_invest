import 'package:analytic_invest/features/profile/domain/entities/profile.dart';
import 'package:analytic_invest/features/register/data/models/user_model.dart';

class ProfileModel extends RegisterModel {
  ProfileModel({
    required super.name,
    required super.email,
    required super.username,
    required super.photo_profile,
    required super.password,
    // ... tambahkan semua parameter yang dibutuhkan RegisterModel
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
        username: json['username'],
        name: json['name'],
        email: json['email'],
        password: json['password'],
        photo_profile: json['photoProfile']
        // ... ambil field lain juga
        );
  }

  @override
  Map<String, dynamic> toJson() {
    return super.toJson();
  }

  @override
  factory ProfileModel.fromEntity(Profile entity) {
    return ProfileModel(
      name: entity.name,
      username: entity.username,
      password: entity.password,
      email: entity.email,
      photo_profile: entity.photo_profile ?? "",
    );
  }
}
