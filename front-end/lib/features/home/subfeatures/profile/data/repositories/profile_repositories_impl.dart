import 'package:dartz/dartz.dart';

import '../../../../../../core/error/exceptions.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../auth/data/datasources/auth_local_data_source.dart';
import '../../../../subfeatures/profile/domain/entities/profile.dart';
import '../../../../subfeatures/profile/domain/repositories/profile_repository.dart';
import '../../domain/usecases/update_profile.dart';
import '../datasources/profile_remote_data_source.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  ProfileRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, Profile>> getProfile() async {
    try {
      final token = await localDataSource.getToken();
      final result = await remoteDataSource.getProfile(token!);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, Profile>> updateProfile(
    UpdateProfileParams param,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteUpdateProfile = await remoteDataSource.updateProfile(
        param,
        token!,
      );
      return Right(remoteUpdateProfile);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> deleteProfile() async {
    try {
      final token = await localDataSource.getToken();
      final message = await remoteDataSource.deleteProfile(token!);
      await localDataSource.deleteToken();
      return Right(message);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }
}
