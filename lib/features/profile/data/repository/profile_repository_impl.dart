import 'dart:io';

import 'package:analytic_invest/core/errors/failures.dart';
import 'package:analytic_invest/core/network/network_info.dart';
import 'package:analytic_invest/features/profile/data/datasource/remote/profile_remote.dart';
import 'package:analytic_invest/features/profile/data/model/profile_model.dart';
import 'package:analytic_invest/features/profile/domain/repositories/profile_repository.dart';
import 'package:analytic_invest/features/register/data/datasources/local/register_local_source.dart';
import 'package:analytic_invest/features/register/data/datasources/remote/register_remote.dart';
import 'package:analytic_invest/features/register/data/models/user_model.dart';
import 'package:analytic_invest/features/register/domain/entities/user.dart';
import 'package:analytic_invest/features/register/domain/repositories/register_repository.dart';
import 'package:analytic_invest/features/register/domain/usecase/register_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class ProfileRepositoryImpl extends ProfileRepository {
  // final RegisterLocalSource localDataSource;
  final ProfileService remoteDataSource;
  final NetworkInfo networkInfo;

  ProfileRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, User>> uploadPhotoProfile(int id, File photo) async {
    // TODO: implement login

    try {
      final connected = await networkInfo.isConnected;
      if (!connected) return Left(NetworkFailure("Tidak ada koneksi"));

      ProfileModel result =
          await remoteDataSource.uploadPhotoProfile(id, photo);
      // print('result' + result.toString());

      return Right(result.toEntity());
    } on DioException catch (e) {
      final response = e.response;

      final message = response?.data is Map<String, dynamic> &&
              response?.data['message'] != null
          ? response?.data['message']
          : "Terjadi kesalahan dari server";
      return Left(ServerFailure(message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }

    // throw UnimplementedError();
  }
}
