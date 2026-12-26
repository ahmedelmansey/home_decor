import 'package:dartz/dartz.dart';
import 'package:home_decor/core/auth/error/exception.dart';
import 'package:home_decor/core/auth/error/failure.dart';
import 'package:home_decor/features/auth/data/datasources/profile_auth_datasource.dart';
import 'package:home_decor/features/auth/domain/entities/user_entities.dart';
import 'package:home_decor/features/auth/domain/repositories/profile_auth_repository.dart';

class ProfileRepositoryImpl implements ProfileAuthRepository {
  final ProfileAuthDatasource profileAuthDataSource;

  ProfileRepositoryImpl({required this.profileAuthDataSource});

  @override
  Future<Either<Failure, void>> deleteAccount() async {
    try {
      await profileAuthDataSource.deleteAccount();
      return const Right(null);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, UserEntities>> updateProfile({
    String? name,
    String? avatarUrl,
  }) async {
    try {
      final user = await profileAuthDataSource.updateProfile(
        name: name,
        avatarUrl: avatarUrl,
      );
      return Right(user);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, String>> uploadProfilePicture({
    required String filePath,
  }) async {
    try {
      final url = await profileAuthDataSource.uploadProfilePicture(
        filePath: filePath,
      );
      return Right(url);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }
}
