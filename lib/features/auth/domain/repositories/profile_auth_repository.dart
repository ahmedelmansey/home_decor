import 'package:dartz/dartz.dart';
import 'package:home_decor/core/auth/error/failure.dart';
import 'package:home_decor/features/auth/domain/entities/user_entities.dart';

abstract class ProfileAuthRepository {
  Future<Either<Failure, UserEntities>> updateProfile({
    String? name,
    String? avatarUrl,
  });

  Future<Either<Failure, String>> uploadProfilePicture({
    required String filePath,
  });

  Future<Either<Failure, void>> deleteAccount();
}
