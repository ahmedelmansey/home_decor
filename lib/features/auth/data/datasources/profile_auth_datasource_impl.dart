import 'dart:io';

import 'package:home_decor/core/auth/error/exception.dart';
import 'package:home_decor/core/auth/network/auth_client.dart';
import 'package:home_decor/core/auth/network/storage_client.dart';
import 'package:home_decor/features/auth/data/datasources/profile_auth_datasource.dart';
import 'package:home_decor/features/auth/data/models/user_model.dart';

class ProfileAuthDatasourceImpl implements ProfileAuthDatasource {
  final AuthClient _authClient;
  final StorageClient _storageClient;

  ProfileAuthDatasourceImpl(this._authClient, this._storageClient);

  @override
  Future<void> deleteAccount() async {
    try {
      await _authClient.deleteAccount();
    } on AuthException {
      rethrow;
    } catch (e) {
      throw ServerException("Failed to delete account : ${e.toString()}");
    }
  }

  @override
  Future<UserModel> updateProfile({String? avatarUrl, String? name}) async {
    try {
      final response = await _authClient.updateProfile(
        name: name,
        avatarUrl: avatarUrl,
      );
      if (response.user == null) {
        throw ServerException("Update Profile Failed");
      }
      return UserModel.fromSupabaseUser(response.user!);
    } on AuthException {
      rethrow;
    } catch (e) {
      throw ServerException("Failed to update profile : ${e.toString()}");
    }
  }

  @override
  Future<String> uploadProfilePicture({required String filePath}) async {
    try {
      final userId = _authClient.currentUser?.id;
      if (userId == null) throw AuthException("User not authenticated");
      final file = File(filePath);
      final fileBytes = await file.readAsBytes();
      final extension = filePath.split('.').last;
      final storagePath = '$userId/avatar.$extension';
      final publicUrl = await _storageClient.uploadFile(
        bucket: 'avatars',
        path: storagePath,
        fileBytes: fileBytes,
        contentType: 'image/$extension',
      );
      await _authClient.updateProfile(avatarUrl: publicUrl);
      return publicUrl;
    } on AuthException {
      rethrow;
    } catch (e) {
      throw ServerException(
        "Failed to upload profile picture : ${e.toString()}",
      );
    }
  }
}
