import 'package:home_decor/features/auth/domain/entities/user_entities.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UserModel extends UserEntities {
  const UserModel({
    required super.id,
    required super.email,
    required super.isEmailVerified,
    required super.createdAt,
    super.displayName,
    super.phoneNumber,
    super.photoUrl,
  });

  factory UserModel.fromSupabaseUser(User user) {
    return UserModel(
      id: user.id,
      email: user.email ?? "",
      isEmailVerified: user.confirmationSentAt != null,
      createdAt: DateTime.parse(user.createdAt),
      phoneNumber: user.phone,
      photoUrl:
          user.userMetadata?['photo_url'] ?? user.userMetadata?['avatar_url'],
      displayName:
          user.userMetadata?['name'] ?? user.userMetadata?['display_name'],
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> toJson) {
    return UserModel(
      id: toJson['id'] as String,
      email: toJson['email'] as String,
      isEmailVerified: toJson['is_email_verified'] as bool,
      createdAt: DateTime.parse(toJson['created_at'] as String),
      photoUrl: toJson['photo_url'] as String,
      phoneNumber: toJson['phone_number'] as String,
      displayName: toJson['display_name'] as String,
    );
  }

  Map<String, dynamic> json() {
    return {
      'id': id,
      'email': email,
      'created_at': createdAt.toIso8601String(),
      'is_email_verified': isEmailVerified,
      'phone_number': phoneNumber,
      'photo_url': photoUrl,
      'display_name': displayName,
    };
  }

  UserModel copyWith(
    String? displayName,
    DateTime? createdAt,
    String? photoUrl,
    String? id,
    String? email,
    String? phoneNumber,
    bool? ieEmailVerified,
  ) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      createdAt: createdAt ?? this.createdAt,
      isEmailVerified: isEmailVerified,
      photoUrl: photoUrl ?? this.photoUrl,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      displayName: displayName ?? this.displayName,
    );
  }
}
