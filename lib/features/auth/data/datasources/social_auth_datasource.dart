import 'package:home_decor/features/auth/data/models/user_model.dart';

abstract class SocialAuthDatasource {
  Future<UserModel> signInWithFaceBook();

  Future<UserModel> signInWithGoogle();
}
