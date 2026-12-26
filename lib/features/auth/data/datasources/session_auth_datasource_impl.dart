import 'package:home_decor/core/auth/error/exception.dart';
import 'package:home_decor/core/auth/network/auth_client.dart';
import 'package:home_decor/features/auth/data/datasources/session_auth_datasource.dart';
import 'package:home_decor/features/auth/data/models/user_model.dart';

class SessionAuthDatasourceImpl implements SessionAuthDatasource {
  final AuthClient _authClient;

  SessionAuthDatasourceImpl(this._authClient);

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final user = _authClient.getCurrentUser;
      if (user == null) return null;
      return UserModel.fromSupabaseUser(user);
    } on AuthException {
      rethrow;
    } catch (e) {
      throw ServerException("Failed to Current User ${e.toString()}");
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _authClient.signOut();
    } on AuthException {
      rethrow;
    } catch (e) {
      throw ServerException("Failed to Sign Out ${e.toString()}");
    }
  }

  @override
  Stream<UserModel?> get authStateChanges {
    return _authClient.authStateChanges.map((authState) {
      final user = authState.session?.user;
      if (user == null) return null;
      return UserModel.fromSupabaseUser(user);
    });
  }
}
