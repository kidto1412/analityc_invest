import 'dart:io';

import 'package:analytic_invest/core/errors/failures.dart';
import 'package:analytic_invest/features/profile/domain/repositories/profile_repository.dart';
import 'package:analytic_invest/features/register/data/models/user_model.dart';
import 'package:analytic_invest/features/register/domain/entities/user.dart';
import 'package:analytic_invest/features/register/domain/repositories/register_repository.dart';
import 'package:dartz/dartz.dart';

class UploadPhotoProfile {
  final ProfileRepository profileRepository;

  const UploadPhotoProfile(this.profileRepository);

  Future<Either<Failure, User>> execute(int id, File photo) async {
    return await profileRepository.uploadPhotoProfile(id, photo);
  }
}
