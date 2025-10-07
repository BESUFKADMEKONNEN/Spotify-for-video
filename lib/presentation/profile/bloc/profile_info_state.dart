import 'package:spotify/domain/entities/auth/user_auth_entity.dart';

abstract class ProfileInfoState {}

class ProfileInfoLoading extends ProfileInfoState {}

class ProfileInfoLoaded extends ProfileInfoState {
  final UserAuthEntity userAuthEntity;

  ProfileInfoLoaded({required this.userAuthEntity});
}

class ProfileInfoFailure extends ProfileInfoState {
  final String error;

  ProfileInfoFailure({required this.error});
}
