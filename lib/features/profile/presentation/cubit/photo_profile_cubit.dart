import 'dart:io';

import 'package:analytic_invest/features/profile/domain/usecase/upload_photo_profile.dart';
import 'package:analytic_invest/features/profile/presentation/cubit/photo_profile_state.dart';
import 'package:analytic_invest/features/register/data/models/user_model.dart';
import 'package:analytic_invest/features/register/domain/entities/user.dart';
import 'package:analytic_invest/features/register/domain/usecase/register_usecase.dart';
import 'package:analytic_invest/features/register/presentation/cubit/register_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UploadPhotoProfileCubit extends Cubit<UploadPhotoProfileState> {
  final UploadPhotoProfile uploadPhotoProfile;
  UploadPhotoProfileCubit({required this.uploadPhotoProfile})
      : super(UploadPhotoProfileInit());

  Future<void> uploadProfile(int id, File photo) async {
    emit(UploadPhotoProfileLoading());
    final response = await uploadPhotoProfile.execute(id, photo);
    response.fold(
        (failure) =>
            emit(UploadPhotoProfileError(failure.message ?? "Uplaod gagal")),
        (data) => emit(UploadPhotoProfileLoaded(data)));
  }
}
