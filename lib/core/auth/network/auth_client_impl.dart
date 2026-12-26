import 'package:home_decor/core/auth/error/exception.dart';
import 'package:home_decor/core/auth/network/auth_client.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthException;

class AuthClientImpl implements AuthClient {
  final GoTrueClient _client;
  final FunctionsClient _functionsClient;

  AuthClientImpl(this._client, this._functionsClient);

  @override
  Future<AuthResponse> signInWithEmail({
    required String email,
    required String password,
  }) async {
    return await _client.signInWithPassword(password: password, email: email);
  }

  @override
  Future<AuthResponse> signUpWithEmail({
    required String email,
    required String password,
    required String name,
    required String mobilePhone,
    required String date,
  }) async {
    return await _client.signUp(
      password: password,
      email: email,
      data: {'name': name, 'mobile_number': mobilePhone, 'date_of_birth': date},
    );
  }

  @override
  Future<void> resetPassword({required String email}) async {
    return await _client.resetPasswordForEmail(email);
  }

  @override
  Future<UserResponse> updatePassword({required String password}) async {
    return await _client.updateUser(UserAttributes(password: password));
  }

  @override
  Future<AuthResponse> verifyPasswordResetOtp({
    required String otpCode,
    required String email,
  }) async {
    return await _client.verifyOTP(
      type: OtpType.recovery,
      email: email,
      token: otpCode,
    );
  }

  @override
  Future<AuthResponse> signInWithIdToken(
    OAuthProvider provider,
    String idToken,
    String? nonce,
  ) async {
    return await _client.signInWithIdToken(
      provider: provider,
      idToken: idToken,
      nonce: nonce,
    );
  }

  @override
  Future<bool> signInWithOAuth(
    OAuthProvider provider, {
    String? redirectTo,
  }) async {
    return await _client.signInWithOAuth(provider, redirectTo: redirectTo);
  }

  @override
  Stream<AuthState> get authStateChanges => _client.onAuthStateChange;

  @override
  User? get currentUser => _client.currentUser;

  @override
  User? get getCurrentUser => _client.currentUser;

  @override
  Future<void> signOut() async {
    return await _client.signOut(scope: SignOutScope.global);
  }

  @override
  Future<UserResponse> updateProfile({String? avatarUrl, String? name}) async {
    final data = <String, dynamic>{};
    if (name != null) data['name'] = name;
    if (avatarUrl != null) data['avatarUrl'] = avatarUrl;
    return await _client.updateUser(UserAttributes(data: data));
  }

  @override
  Future<void> deleteUser(String userId) async {
    await deleteAccount();
  }

  @override
  Future<void> deleteAccount() async {
    final session = _client.currentSession;
    if (session == null) {
      throw AuthException('User not authenticated');
    }

    final response = await _functionsClient.invoke(
      'delete_account',
      headers: {'Authorization': 'Bearer ${session.accessToken}'},
    );

    if (response.status != 200) {
      throw ServerException(
        'Failed to delete account (${response.status}): ${response.data}',
      );
    }

    await _client.signOut(scope: SignOutScope.global);
  }
}
