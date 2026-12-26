import 'package:dartz/dartz.dart';
import 'package:home_decor/core/auth/error/failure.dart';
import 'package:home_decor/features/auth/domain/entities/user_entities.dart';

abstract class SocialAuthRepository {
  Future<Either<Failure, UserEntities>> signInWithFaceBook();

  Future<Either<Failure, UserEntities>> signInWithGoogle();
}
