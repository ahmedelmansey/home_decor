import 'package:home_decor/features/auth/data/models/user_model.dart';
import 'package:home_decor/features/auth/domain/entities/user_entities.dart';

abstract class EmailAuthDatasource {
  Future<UserEntities> signInWithEmail({
    required String email,
    required String password,
  });

  Future<UserEntities> signUpWithEmail({
    required String email,
    required String name,
    required String password,
    required String mobilePhone ,
    required String date,
  });

  Future<void> resetPassword({required String email});

  Future<UserModel> verifyPasswordResetOtp({
    required String otpCode,
    required String email,
  });

  Future<void> updatePassword({required String password});
}
