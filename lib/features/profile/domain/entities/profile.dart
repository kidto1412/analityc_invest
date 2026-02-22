import 'package:analytic_invest/features/register/domain/entities/user.dart';

class Profile extends User {
  Profile(
      {super.id,
      required super.name,
      required super.username,
      required super.password,
      required super.email,
      super.photo_profile,
      super.created_at,
      super.updated_at});
}
