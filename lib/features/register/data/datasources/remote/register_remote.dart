import 'dart:io';

import 'package:analytic_invest/core/constants/app_constants.dart';
import 'package:analytic_invest/core/di/injection_container.dart';
import 'package:analytic_invest/core/utils/apiService.dart';
import 'package:analytic_invest/features/register/data/models/user_model.dart';
import 'package:analytic_invest/features/register/domain/entities/user.dart';
import 'package:dio/dio.dart';

abstract class RegisterRemote {
  Future<RegisterModel> register(User data);
  Future<RegisterModel> uploadPhotoProfile(int id, File foto);
}

class RegisterService extends RegisterRemote {
  final Dio dio;
  RegisterService(this.dio);

  @override
  Future<RegisterModel> register(User request) async {
    print(RegisterModel.fromEntity(request).toJson());
    final response = await ApiService().post('/user/register',
        data: RegisterModel.fromEntity(request).toJson());
    // var response = await dio.post(AppConstants.baseUrl + "/user/register",
    //     data: RegisterModel.fromEntity(request).toJson());
    final data = response.data['data']; // ambil token dari 'data'
    return RegisterModel.formJson(data);
  }

  @override
  Future<RegisterModel> uploadPhotoProfile(int id, File photo) async {
    FormData formData = FormData.fromMap({
      'userId': id.toString(), // kirim sebagai string (bukan int)
      'photo': photo,
    });

    final response = await ApiService().upload('/upload-photo', formData);
    await dio.post(AppConstants.baseUrl + "/user/register",
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
        ));
    final data = response.data['data']; // ambil token dari 'data'
    return RegisterModel.formJson(data);
  }
}
