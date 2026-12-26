import 'package:equatable/equatable.dart';
import 'package:home_decor/features/auth/domain/entities/user_entities.dart';

abstract class SocialAuthState extends Equatable {
  const SocialAuthState();

  @override
  List<Object?> get props => [];
}

class SocialAuthInitial extends SocialAuthState {}

class SocialAuthLoading extends SocialAuthState {}

class SocialAuthSuccess extends SocialAuthState {
  final UserEntities user;

  const SocialAuthSuccess(this.user);

  @override
  List<Object?> get props => [user];
}

class SocialAuthError extends SocialAuthState {
  final String message;

  const SocialAuthError(this.message);

  @override
  List<Object?> get props => [message];
}

class SocialAuthLaunched extends SocialAuthState {}
