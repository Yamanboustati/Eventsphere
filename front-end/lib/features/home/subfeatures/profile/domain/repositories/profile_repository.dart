import 'package:dartz/dartz.dart';

import "../../../../../../core/error/failures.dart";
import '../entities/profile.dart';
import '../usecases/update_profile.dart';

abstract class ProfileRepository {
  Future<Either<Failure, Profile>> getProfile();

  Future<Either<Failure, Profile>> updateProfile(UpdateProfileParams param);

  Future<Either<Failure, String>> deleteProfile();
}
