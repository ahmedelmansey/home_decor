import 'package:home_decor/features/auth/data/models/user_model.dart';

abstract class ProfileAuthDatasource {
  Future<UserModel> updateProfile({String? avatarUrl, String? name});

  Future<String> uploadProfilePicture({required String filePath});

  Future<void> deleteAccount();
}
