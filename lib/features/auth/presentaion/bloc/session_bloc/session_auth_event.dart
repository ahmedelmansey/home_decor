import 'package:equatable/equatable.dart';
import 'package:home_decor/features/auth/domain/entities/user_entities.dart';

abstract class SessionAuthEvent extends Equatable {
  const SessionAuthEvent();

  @override
  List<Object?> get props => [];
}

class CheckAuthStatusEvent extends SessionAuthEvent {
  const CheckAuthStatusEvent();
}

class SignOutEvent extends SessionAuthEvent {
  const SignOutEvent();
}

class AuthStateChangedEvent extends SessionAuthEvent {
  final UserEntities? user;

  const AuthStateChangedEvent(this.user);

  @override
  List<Object?> get props => [user];
}
