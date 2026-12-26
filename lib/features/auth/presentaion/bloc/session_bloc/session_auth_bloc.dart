import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_decor/features/auth/domain/repositories/session_auth_repository.dart';
import 'package:home_decor/features/auth/presentaion/bloc/session_bloc/session_auth_event.dart';
import 'package:home_decor/features/auth/presentaion/bloc/session_bloc/session_auth_state.dart';

class SessionBloc extends Bloc<SessionAuthEvent, SessionAuthState> {
  final SessionAuthRepository sessionRepository;
  StreamSubscription? _authStateSubscription;

  SessionBloc({required this.sessionRepository}) : super(SessionInitial()) {
    on<CheckAuthStatusEvent>(_onCheckAuthStatus);
    on<SignOutEvent>(_onSignOut);
    on<AuthStateChangedEvent>(_onAuthStateChanged);

    _authStateSubscription = sessionRepository.authStateChanges.listen((user) {
      add(AuthStateChangedEvent(user));
    });
  }

  Future<void> _onCheckAuthStatus(
    CheckAuthStatusEvent event,
    Emitter<SessionAuthState> emit,
  ) async {
    emit(SessionLoading());
    final result = await sessionRepository.getCurrentUser();
    result.fold((failure) => emit(SessionError(failure.message)), (user) {
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(Unauthenticated());
      }
    });
  }

  Future<void> _onSignOut(
    SignOutEvent event,
    Emitter<SessionAuthState> emit,
  ) async {
    emit(SessionLoading());
    final result = await sessionRepository.signOut();
    result.fold(
      (failure) => emit(SessionError(failure.message)),
      (_) => emit(Unauthenticated()),
    );
  }

  void _onAuthStateChanged(
    AuthStateChangedEvent event,
    Emitter<SessionAuthState> emit,
  ) {
    if (event.user != null) {
      emit(Authenticated(event.user!));
    } else {
      emit(Unauthenticated());
    }
  }

  @override
  Future<void> close() {
    _authStateSubscription?.cancel();
    return super.close();
  }
}
