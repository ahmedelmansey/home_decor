import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_decor/features/auth/domain/repositories/email_auth_repository.dart';
import 'package:home_decor/features/auth/presentaion/bloc/email_bloc/email_auth_event.dart';
import 'package:home_decor/features/auth/presentaion/bloc/email_bloc/email_auth_state.dart';

class EmailAuthBloc extends Bloc<EmailAuthEvent, EmailAuthState> {
  final EmailAuthRepository emailAuthRepository;

  EmailAuthBloc({required this.emailAuthRepository})
    : super(EmailAuthInitial()) {
    on<SignUpWithEmailEvent>(_onSignUpWithEmail);
    on<SignInWithEmailEvent>(_onSignInWithEmail);
    on<SendPasswordRestOtpEvent>(_onSendPasswordRestOtp);
    on<VerifyPasswordRestOtpEvent>(_onVerifyPasswordRestOtp);
    on<UpdatePasswordEvent>(_onUpdatePassword);
  }

  Future<void> _onSignUpWithEmail(
    SignUpWithEmailEvent event,
    Emitter<EmailAuthState> emit,
  ) async {
    emit(EmailAuthLoading());
    final result = await emailAuthRepository.signUpWithEmail(
      email: event.email,
      password: event.password,
      name: event.name,
      mobilePhone: event.mobilePhone,
      date: event.date,
    );
    result.fold(
      (failure) => emit(EmailAuthError(failure.message)),
      (user) => emit(EmailAuthSuccess(user)),
    );
  }

  Future<void> _onSignInWithEmail(
    SignInWithEmailEvent event,
    Emitter<EmailAuthState> emit,
  ) async {
    emit(EmailAuthLoading());
    final result = await emailAuthRepository.signInWithEmail(
      email: event.email,
      password: event.password,
    );
    result.fold(
      (failure) => emit(EmailAuthError(failure.message)),
      (user) => emit(EmailAuthSuccess(user)),
    );
  }

  Future<void> _onSendPasswordRestOtp(
    SendPasswordRestOtpEvent event,
    Emitter<EmailAuthState> emit,
  ) async {
    emit(EmailAuthLoading());
    final result = await emailAuthRepository.resetPassword(email: event.email);
    result.fold(
      (failure) => emit(EmailAuthError(failure.message)),
      (_) => emit(const PasswordResetOtpSent('Password reset email sent')),
    );
  }

  Future<void> _onVerifyPasswordRestOtp(
    VerifyPasswordRestOtpEvent event,
    Emitter<EmailAuthState> emit,
  ) async {
    emit(EmailAuthLoading());
    final result = await emailAuthRepository.verifyPasswordResetOtp(
      email: event.email,
      otpCode: event.otp,
    );
    result.fold(
      (failure) => emit(EmailAuthError(failure.message)),
      (_) => emit(PasswordResetOtpVerify()),
    );
  }

  Future<void> _onUpdatePassword(
    UpdatePasswordEvent event,
    Emitter<EmailAuthState> emit,
  ) async {
    emit(EmailAuthLoading());
    final result = await emailAuthRepository.updatePassword(
      password: event.password,
    );
    result.fold(
      (failure) => emit(EmailAuthError(failure.message)),
      (_) => emit(PasswordUpdated()),
    );
  }
}
