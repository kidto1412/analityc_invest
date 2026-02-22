import 'dart:io';

import 'package:analytic_invest/core/constants/app_constants.dart';
import 'package:analytic_invest/core/di/injection_container.dart';
import 'package:analytic_invest/core/utils/apiService.dart';
import 'package:analytic_invest/features/profile/data/model/profile_model.dart';
import 'package:analytic_invest/features/register/data/models/user_model.dart';
import 'package:analytic_invest/features/register/domain/entities/user.dart';
import 'package:dio/dio.dart';

abstract class ProfileService {
  Future<ProfileModel> uploadPhotoProfile(int id, File foto);
}

class ProfileServiceImpl extends ProfileService {
  final Dio dio;
  ProfileServiceImpl(this.dio);

  @override
  Future<ProfileModel> uploadPhotoProfile(int id, File photo) async {
    final fileName = photo.path.split('/').last;
    FormData formData = FormData.fromMap({
      'userId': id.toString(), // kirim sebagai string (bukan int)
      'photo': await MultipartFile.fromFile(photo.path, filename: fileName),
    });
    print(formData);
    final response = await ApiService().upload('/user/upload-photo', formData);

    final data = response.data['data']; // ambil token dari 'data'
    print(data);
    return ProfileModel.fromJson(data);
  }
}
