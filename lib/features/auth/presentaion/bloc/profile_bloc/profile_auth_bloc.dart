import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_decor/features/auth/domain/repositories/profile_auth_repository.dart';
import 'package:home_decor/features/auth/presentaion/bloc/profile_bloc/profile_auth_event.dart';
import 'package:home_decor/features/auth/presentaion/bloc/profile_bloc/profile_auth_state.dart';

class ProfileAuthBloc extends Bloc<ProfileAuthEvent, ProfileAuthState> {
  final ProfileAuthRepository profileAuthRepository;

  ProfileAuthBloc({required this.profileAuthRepository})
    : super(ProfileInitial()) {
    on<UpdateProfileEvent>(_updateProfileEvent);
    on<UploadProfilePictureEvent>(_uploadProfilePictureEvent);
    on<DeleteAccountEvent>(_deleteAccountEvent);
  }

  Future<void> _updateProfileEvent(
    UpdateProfileEvent event,
    Emitter<ProfileAuthState> emit,
  ) async {
    emit(ProfileLoading());
    final result = await profileAuthRepository.updateProfile(
      name: event.name,
      avatarUrl: event.avatarUrl,
    );
    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (user) => emit(ProfileUpdated(user)),
    );
  }

  Future<void> _uploadProfilePictureEvent(
    UploadProfilePictureEvent event,
    Emitter<ProfileAuthState> emit,
  ) async {
    emit(ProfileLoading());
    final result = await profileAuthRepository.uploadProfilePicture(
      filePath: event.filePath,
    );
    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (url) => emit(ProfilePictureUploaded(url)),
    );
  }

  Future<void> _deleteAccountEvent(
    DeleteAccountEvent event,
    Emitter<ProfileAuthState> emit,
  ) async {
    emit(ProfileLoading());
    final result = await profileAuthRepository.deleteAccount();
    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (_) => emit(AccountDeleted()),
    );
  }
}
