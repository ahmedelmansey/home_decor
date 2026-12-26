import 'package:home_decor/features/auth/data/models/user_model.dart';

abstract class SessionAuthDatasource {
  Future<UserModel?> getCurrentUser();
  Future<void> signOut();
  Stream<UserModel?> get authStateChanges;
}