import 'package:equatable/equatable.dart';

class UserEntities extends Equatable {
  final DateTime createdAt;

  final String? displayName;
  final String? photoUrl;

  final String? phoneNumber;
  final String id;

  final String email;

  final bool isEmailVerified;

  const UserEntities({
    required this.createdAt,
    this.displayName,
    this.photoUrl,
    this.phoneNumber,
    required this.id,
    required this.email,
    required this.isEmailVerified,
  });

  @override
  List<Object?> get props => [
    createdAt,
    displayName,
    photoUrl,
    phoneNumber,
    id,
    email,
    isEmailVerified,
  ];
}
