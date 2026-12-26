import 'package:dartz/dartz.dart';
import 'package:home_decor/core/auth/error/exception.dart';
import 'package:home_decor/core/auth/error/failure.dart';
import 'package:home_decor/features/auth/data/datasources/email_auth_datasource.dart';
import 'package:home_decor/features/auth/data/models/user_model.dart';
import 'package:home_decor/features/auth/domain/entities/user_entities.dart';
import 'package:home_decor/features/auth/domain/repositories/email_auth_repository.dart';

class EmailAuthRepositoryImpl implements EmailAuthRepository {
  final EmailAuthDatasource _emailAuthDatasource;

  EmailAuthRepositoryImpl({required EmailAuthDatasource emailAuthDataSource})
    : _emailAuthDatasource = emailAuthDataSource;

  @override
  Future<Either<Failure, void>> resetPassword({required String email}) async {
    try {
      await _emailAuthDatasource.resetPassword(email: email);
      return Right(null);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure("UnExpected Error : ${e.toString()}"));
    }
  }

  @override
  Future<Either<Failure, UserEntities>> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _emailAuthDatasource.signInWithEmail(
        email: email,
        password: password,
      );
      return Right(user);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure("UnExpected Error : ${e.toString()}"));
    }
  }

  @override
  Future<Either<Failure, UserEntities>> signUpWithEmail({
    required String email,
    required String name,
    required String password,
    required String date,
    required String mobilePhone,
  }) async {
    try {
      final user = await _emailAuthDatasource.signUpWithEmail(
        email: email,
        name: name,
        password: password,
        mobilePhone: mobilePhone,
        date: date,
      );
      return Right(user);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure("UnExpected Error : ${e.toString()}"));
    }
  }

  @override
  Future<Either<Failure, void>> updatePassword({
    required String password,
  }) async {
    try {
      await _emailAuthDatasource.updatePassword(password: password);
      return Right(null);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure("UnExpected Error : ${e.toString()}"));
    }
  }

  @override
  Future<Either<Failure, UserModel>> verifyPasswordResetOtp({
    required String otpCode,
    required String email,
  }) async {
    try {
      final user = await _emailAuthDatasource.verifyPasswordResetOtp(
        otpCode: otpCode,
        email: email,
      );
      return Right(user);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure("UnExpected Error : ${e.toString()}"));
    }
  }
}
