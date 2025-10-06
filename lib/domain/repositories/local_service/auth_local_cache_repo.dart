import 'package:dartz/dartz.dart';
import 'package:spotify/domain/entities/auth/user_auth_entity.dart';

abstract class AuthLocalCacheRepo {
  Future<Either<String, bool>> cacheUser(UserAuthEntity user);
  Future<Either<String, UserAuthEntity>> getCachedUser();
  Future<Either<String, bool>> clearCachedUser();
}
