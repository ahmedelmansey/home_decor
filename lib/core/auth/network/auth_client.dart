import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthClient {
  Future<AuthResponse> signInWithEmail({
    required String email,
    required String password,
  });

  Future<AuthResponse> signUpWithEmail({
    required String email,
    required String password,
    required String name,
    required String mobilePhone ,
    required String date,
  });

  Future<void> resetPassword({required String email});

  Future<AuthResponse> verifyPasswordResetOtp({
    required String otpCode,
    required String email,
  });

  Future<UserResponse> updatePassword({required String password});

  Future<AuthResponse> signInWithIdToken(
    OAuthProvider provider,
    String idToken,
    String? nonce,
  );

  Future<bool> signInWithOAuth(OAuthProvider provider, {String? redirectTo});

  Future<void> signOut();

  User? get currentUser;

  User? get getCurrentUser;

  Stream<AuthState> get authStateChanges;

  Future<UserResponse> updateProfile({String? name, String? avatarUrl});

  Future<void> deleteUser(String userId);

  Future<void> deleteAccount();
}
