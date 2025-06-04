import '../../../../subfeatures/profile/domain/entities/profile.dart';
import '../../../../subfeatures/profile/domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_data_source.dart';
import '../models/profile_model.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Profile> getProfile() async {
    return await remoteDataSource.getProfile();
  }

  @override
  Future<void> updateProfile(Profile profile) async {
    final profileModel = ProfileModel(
      id: profile.id,
      name: profile.name,
      email: profile.email,
      phone: profile.phone,
      latitude: profile.latitude,
      longitude: profile.longitude,
    );
    await remoteDataSource.updateProfile(profileModel);
  }
}
