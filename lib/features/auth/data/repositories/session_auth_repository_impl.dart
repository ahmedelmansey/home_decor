import 'package:dartz/dartz.dart';
import 'package:home_decor/core/auth/error/exception.dart';
import 'package:home_decor/core/auth/error/failure.dart';
import 'package:home_decor/features/auth/data/datasources/session_auth_datasource.dart';
import 'package:home_decor/features/auth/domain/entities/user_entities.dart';
import 'package:home_decor/features/auth/domain/repositories/session_auth_repository.dart';

class SessionAuthRepositoryImpl implements SessionAuthRepository {
  final SessionAuthDatasource _sessionAuthDatasource;

  SessionAuthRepositoryImpl({required this._sessionAuthDatasource});

  @override
  Future<Either<Failure, UserEntities?>> getCurrentUser() async {
    try {
      final user = await _sessionAuthDatasource.getCurrentUser();
      return Right(user);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(AuthFailure(e.message));
    } catch (e) {
      return Left(ServerFailure("UnExpected Error : ${e.toString()}"));
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await _sessionAuthDatasource.signOut();
      return Right(null);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(AuthFailure(e.message));
    } catch (e) {
      return Left(ServerFailure("UnExpected Error : ${e.toString()}"));
    }
  }

  @override
  Stream<UserEntities?> get authStateChanges =>
      _sessionAuthDatasource.authStateChanges;
}
