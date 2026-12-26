import 'package:dartz/dartz.dart';
import 'package:home_decor/core/auth/error/failure.dart';
import 'package:home_decor/features/auth/data/models/user_model.dart';
import 'package:home_decor/features/auth/domain/entities/user_entities.dart';

abstract class EmailAuthRepository {
  Future<Either<Failure, UserEntities>> signInWithEmail({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntities>> signUpWithEmail({
    required String email,
    required String name,
    required String password,
    required String date ,
    required String mobilePhone ,
  });

  Future<Either<Failure, void>> resetPassword({required String email});

  Future<Either<Failure, UserModel>> verifyPasswordResetOtp({
    required String otpCode,
    required String email,
  });

  Future<Either<Failure, void>> updatePassword({required String password});
}
