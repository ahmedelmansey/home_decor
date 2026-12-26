import 'package:google_sign_in/google_sign_in.dart';
import 'package:home_decor/core/auth/error/exception.dart';
import 'package:home_decor/core/auth/network/auth_client.dart';
import 'package:home_decor/features/auth/data/datasources/social_auth_datasource.dart';
import 'package:home_decor/features/auth/data/models/user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthException;

class SocialAuthDatasourceImpl implements SocialAuthDatasource {
  final AuthClient _authClient;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  bool _isInitialized = false;

  Future<void> ensureInitialized() async {
    if (_isInitialized) return;
    await _googleSignIn.initialize(
      serverClientId:
          '1031565597427-fn9lmh03q2nii6gbg6jder9uh01nhdag.apps.googleusercontent.com',
    );
    _isInitialized = true;
  }

  SocialAuthDatasourceImpl(this._authClient);

  @override
  Future<UserModel> signInWithGoogle() async {
    try {
      await ensureInitialized();
      final googleUser = await _googleSignIn.authenticate();
      final idToken = googleUser.authentication.idToken;

      if (idToken == null) {
        throw ServerException('Failed to get Google ID token');
      }
      final response = await _authClient.signInWithIdToken(
        OAuthProvider.google,
        idToken,
        null,
      );
      if (response.user == null) {
        throw AuthException('Failed to sign in with Google');
      }

      return UserModel.fromSupabaseUser(response.user!);
    } on AuthException {
      rethrow;
    } catch (e) {
      throw ServerException('Failed to sign in with Google: ${e.toString()}');
    }
  }

  @override
  Future<UserModel> signInWithFaceBook() async {
    try {
      final launched = await _authClient.signInWithOAuth(
        OAuthProvider.facebook,
        redirectTo: 'io.supabase.flutter://login-callback',
      );

      if (!launched) {
        throw ServerException('Failed to launch Facebook login');
      }

      final currentUser = Supabase.instance.client.auth.currentUser;
      if (currentUser == null) {
        throw AuthException('Facebook sign-in started; waiting for session');
      }
      return UserModel.fromSupabaseUser(currentUser);
    } on AuthException {
      rethrow;
    } catch (e) {
      throw ServerException('Failed to sign in with Facebook: ${e.toString()}');
    }
  }
}
