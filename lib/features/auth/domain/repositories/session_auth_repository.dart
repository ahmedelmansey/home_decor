import 'package:dartz/dartz.dart';
import 'package:home_decor/core/auth/error/failure.dart';
import 'package:home_decor/features/auth/domain/entities/user_entities.dart';

abstract class SessionAuthRepository {
  Future<Either<Failure, UserEntities?>> getCurrentUser();

  Future<Either<Failure, void>> signOut();

  Stream<UserEntities?> get authStateChanges;
}
