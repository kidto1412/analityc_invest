import 'package:analytic_invest/features/register/domain/entities/user.dart';
import 'package:equatable/equatable.dart';

abstract class UploadPhotoProfileState extends Equatable {
  const UploadPhotoProfileState();

  @override
  List<Object> get props => [];
}

class UploadPhotoProfileInit extends UploadPhotoProfileState {}

class UploadPhotoProfileLoading extends UploadPhotoProfileState {}

class UploadPhotoProfileLoaded extends UploadPhotoProfileState {
  final User user;

  const UploadPhotoProfileLoaded(this.user);

  @override
  List<Object> get props => [user];
}

class UploadPhotoProfileError extends UploadPhotoProfileState {
  final String message;

  const UploadPhotoProfileError(this.message);

  @override
  List<Object> get props => [message];
}
