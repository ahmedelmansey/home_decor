import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_decor/features/auth/domain/repositories/social_auth_repository.dart';
import 'package:home_decor/features/auth/presentaion/bloc/social_bloc/social_auth_event.dart';
import 'package:home_decor/features/auth/presentaion/bloc/social_bloc/social_auth_state.dart';

class SocialAuthBloc extends Bloc<SocialAuthEvent, SocialAuthState> {
  final SocialAuthRepository socialAuthRepository;

  SocialAuthBloc({required this.socialAuthRepository})
    : super(SocialAuthInitial()) {
    on<SignInWithGoogleEvent>(_onSignInWithGoogle);
    on<SignInWithFaceBookEvent>(_onSignInWithFacebook);
  }

  Future<void> _onSignInWithGoogle(
    SignInWithGoogleEvent event,
    Emitter<SocialAuthState> emit,
  ) async {
    emit(SocialAuthLoading());
    final result = await socialAuthRepository.signInWithGoogle();
    result.fold(
      (failure) => emit(SocialAuthError(failure.message)),
      (user) => emit(SocialAuthSuccess(user)),
    );
  }

  Future<void> _onSignInWithFacebook(
    SignInWithFaceBookEvent event,
    Emitter<SocialAuthState> emit,
  ) async {
    emit(SocialAuthLoading());
    final result = await socialAuthRepository.signInWithFaceBook();
    result.fold(
      (failure) => emit(SocialAuthError(failure.message)),
      (user) => emit(SocialAuthSuccess(user)),
    );
  }
}
