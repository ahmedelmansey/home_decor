import 'package:equatable/equatable.dart';
import 'package:home_decor/features/auth/domain/entities/user_entities.dart';

abstract class ProfileAuthState extends Equatable {
  const ProfileAuthState();

  @override
  List<Object?> get props => [];
}

class ProfileInitial extends ProfileAuthState {}

class ProfileLoading extends ProfileAuthState {}

class ProfileUpdated extends ProfileAuthState {
  final UserEntities user;

  const ProfileUpdated(this.user);

  @override
  List<Object?> get props => [user];
}

class ProfilePictureUploaded extends ProfileAuthState {
  final String url;

  const ProfilePictureUploaded(this.url);

  @override
  List<Object?> get props => [url];
}

class AccountDeleted extends ProfileAuthState {}

class ProfileError extends ProfileAuthState {
  final String message;

  const ProfileError(this.message);

  @override
  List<Object?> get props => [message];
}
