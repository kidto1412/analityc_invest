import 'dart:io';
import 'package:analytic_invest/core/constants/app_constants.dart';
import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;

  ApiService({String? baseUrl})
      : _dio = Dio(BaseOptions(
          baseUrl: baseUrl ?? AppConstants.baseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
          headers: {
            'Accept': 'application/json',
          },
        ));

  // Optional: Set token secara global
  void setToken(String token) {
    _dio.options.headers["Authorization"] = "Bearer $token";
  }

  // GET
  Future<Response> get(String path, {Map<String, dynamic>? queryParams}) {
    return _dio.get(path, queryParameters: queryParams);
  }

  // POST
  Future<Response> post(String path, {dynamic data}) {
    return _dio.post(path, data: data);
  }

  // PUT
  Future<Response> put(String path, {dynamic data}) {
    return _dio.put(path, data: data);
  }

  // DELETE
  Future<Response> delete(String path, {dynamic data}) {
    return _dio.delete(path, data: data);
  }

  // Upload file (FormData)
  Future<Response> upload(
    String path,
    FormData data,
  ) async {
    // final fileName = file.path.split('/').last;
    // final formData = FormData.fromMap({
    //   ...fields,
    //   fileFieldName: await MultipartFile.fromFile(
    //     file.path,
    //     filename: fileName,
    //   ),
    // });

    return _dio.post(
      path,
      data: data,
      options: Options(contentType: 'multipart/form-data'),
    );
  }
}
