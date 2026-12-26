import 'package:home_decor/core/auth/error/exception.dart';
import 'package:home_decor/core/auth/network/auth_client.dart';
import 'package:home_decor/features/auth/data/datasources/email_auth_datasource.dart';
import 'package:home_decor/features/auth/data/models/user_model.dart';

class EmailAuthDatasourceImpl implements EmailAuthDatasource {
  final AuthClient _authClient;

  EmailAuthDatasourceImpl(this._authClient);

  @override
  Future<UserModel> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _authClient.signInWithEmail(
        email: email,
        password: password,
      );
      if (response.user == null) {
        throw AuthException("Sign In Failed");
      }
      return UserModel.fromSupabaseUser(response.user!);
    } on AuthException {
      rethrow;
    } catch (e) {
      throw ServerException("Failed to Sign In : ${e.toString()}");
    }
  }

  @override
  Future<UserModel> signUpWithEmail({
    required String email,
    required String name,
    required String password,
    required String mobilePhone,
    required String date,
  }) async {
    try {
      final response = await _authClient.signUpWithEmail(
        email: email,
        password: password,
        name: name,
        date: date,
        mobilePhone: mobilePhone,
      );
      if (response.user == null) {
        throw AuthException("Sign Up Failed");
      }
      return UserModel.fromSupabaseUser(response.user!);
    } on AuthException {
      rethrow;
    } catch (e) {
      throw ServerException("Failed to Sign Up : ${e.toString()}");
    }
  }

  @override
  Future<void> updatePassword({required String password}) async {
    try {
      await _authClient.updatePassword(password: password);
    } on AuthException {
      rethrow;
    } catch (e) {
      throw ServerException("Failed to Update Password : ${e.toString()}");
    }
  }

  @override
  Future<UserModel> verifyPasswordResetOtp({
    required String otpCode,
    required String email,
  }) async {
    try {
      final response = await _authClient.verifyPasswordResetOtp(
        otpCode: otpCode,
        email: email,
      );
      if (response.user == null) {
        throw AuthException("Verify Password Failed");
      }
      return UserModel.fromSupabaseUser(response.user!);
    } on AuthException {
      rethrow;
    } catch (e) {
      throw ServerException("Failed to Verify Password : ${e.toString()}");
    }
  }

  @override
  Future<void> resetPassword({required String email}) async {
    try {
      await _authClient.resetPassword(email: email);
    } on AuthException {
      rethrow;
    } catch (e) {
      throw ServerException("Failed to Reset Password  : ${e.toString()}");
    }
  }
}
