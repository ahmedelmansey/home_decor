import 'package:equatable/equatable.dart';
import 'package:home_decor/features/auth/domain/entities/user_entities.dart';

abstract class SessionAuthState extends Equatable {
  const SessionAuthState();

  @override
  List<Object?> get props => [];
}

class SessionInitial extends SessionAuthState {}

class SessionLoading extends SessionAuthState {}

class Authenticated extends SessionAuthState {
  final UserEntities user;

  const Authenticated(this.user);

  @override
  List<Object?> get props => [user];
}

class Unauthenticated extends SessionAuthState {}

class SessionError extends SessionAuthState {
  final String message;

  const SessionError(this.message);

  @override
  List<Object?> get props => [message];
}
