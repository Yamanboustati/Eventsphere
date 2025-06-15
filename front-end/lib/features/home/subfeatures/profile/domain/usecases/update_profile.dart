import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../../../core/error/failures.dart';
import '../repositories/profile_repository.dart';

class UpdateProfile {
  final ProfileRepository repository;

  UpdateProfile(this.repository);

  Future<Either<Failure, String>> call({
    required UpdateProfileParams params,
  }) async => await repository.updateProfile(params);
}

// ignore: must_be_immutable
class UpdateProfileParams extends Equatable {
  String? firstName;
  String? lastName;
  int? phoneNumber;
  String? photo;
  double? latitude;
  double? longitude;

  UpdateProfileParams({
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.photo,
    this.latitude,
    this.longitude,
  });

  @override
  List<Object?> get props => [
    firstName,
    lastName,
    phoneNumber,
    photo,
    latitude,
    longitude,
  ];
}
