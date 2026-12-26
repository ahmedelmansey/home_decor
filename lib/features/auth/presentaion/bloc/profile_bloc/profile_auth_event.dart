import 'package:equatable/equatable.dart';

abstract class ProfileAuthEvent extends Equatable {
  const ProfileAuthEvent();

  @override
  List<Object?> get props => [];
}

class UpdateProfileEvent extends ProfileAuthEvent {
  final String? name;
  final String? avatarUrl;

  const UpdateProfileEvent({this.name, this.avatarUrl});

  @override
  List<Object?> get props => [name, avatarUrl];
}

class UploadProfilePictureEvent extends ProfileAuthEvent {
  final String filePath;

  const UploadProfilePictureEvent({required this.filePath});

  @override
  List<Object?> get props => [filePath];
}

class DeleteAccountEvent extends ProfileAuthEvent {
  const DeleteAccountEvent();
}
