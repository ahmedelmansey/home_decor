import 'package:equatable/equatable.dart';

abstract class EmailAuthEvent extends Equatable {
  const EmailAuthEvent();

  @override
  List<Object?> get props => [];
}

class SignUpWithEmailEvent extends EmailAuthEvent {
  final String email;
  final String password;
  final String name;
  final String date;
  final String mobilePhone;

  const SignUpWithEmailEvent({
    required this.email,
    required this.password,
    required this.name,
    required this.mobilePhone,
    required this.date,
  });

  @override
  List<Object?> get props => [email, password, name];
}

class SignInWithEmailEvent extends EmailAuthEvent {
  final String email;
  final String password;

  const SignInWithEmailEvent({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class SendPasswordRestOtpEvent extends EmailAuthEvent {
  final String email;

  const SendPasswordRestOtpEvent({required this.email});

  @override
  List<Object?> get props => [email];
}

class VerifyPasswordRestOtpEvent extends EmailAuthEvent {
  final String email;
  final String otp;

  const VerifyPasswordRestOtpEvent({required this.email, required this.otp});

  @override
  List<Object?> get props => [email, otp];
}

class UpdatePasswordEvent extends EmailAuthEvent {
  final String password;

  const UpdatePasswordEvent({required this.password});

  @override
  List<Object?> get props => [password];
}
