import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/usecases/usecase.dart';
import '../../../../../auth/domain/usecases/logout.dart';
import '../../domain/usecases/delete_profile.dart';
import '../../domain/usecases/get_profile.dart';
import '../../domain/usecases/update_profile.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetProfileUseCase getProfile;
  final UpdateProfileUseCase updateProfile;
  final DeleteProfileUseCase deleteProfile;
  final Logout logout;

  ProfileBloc({
    required this.getProfile,
    required this.updateProfile,
    required this.deleteProfile,
    required this.logout,
  }) : super(ProfileInitial()) {
    on<GetProfileEvent>(_onGetProfile);
    on<UpdateProfileEvent>(_onUpdateProfile);
    on<DeleteProfileEvent>(_onDeleteProfile);
    on<LogoutEvent>(_onLogoutEvent);
  }

  Future<void> _onGetProfile(
    GetProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());
    final result = await getProfile(params: UseCaseNoParams());
    result.fold(
      (failure) => emit(ProfileError(message: 'get profile failed')),
      (profile) => emit(ProfileLoaded(profile: profile)),
    );
  }

  Future<void> _onUpdateProfile(
    UpdateProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileUpdating());
    final result = await updateProfile(
      params: UpdateProfileParams(
        firstName: event.firstName,
        lastName: event.lastName,
        phoneNumber: int.tryParse(event.phoneNumber) ?? 0,
        photo: event.photo,
        latitude: event.latitude,
        longitude: event.longitude,
      ),
    );
    result.fold(
      (failure) => emit(ProfileError(message: 'get profile failed')),
      (profile) => emit(ProfileUpdated(profile: profile)),
    );
  }

  Future<void> _onDeleteProfile(
    DeleteProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    final result = await deleteProfile(params: UseCaseNoParams());
    result.fold(
      (failure) => emit(ProfileError(message: 'delete profile failed')),
      (profile) => emit(ProfileDeleted()),
    );
  }

  Future<void> _onLogoutEvent(
    LogoutEvent event,
    Emitter<ProfileState> emit,
  ) async {
    final result = await logout(params: UseCaseNoParams());
    result.fold(
      (failure) => emit(ProfileError(message: 'logout failed')),
      (profile) => emit(ProfileLoggedout()),
    );
  }
}
