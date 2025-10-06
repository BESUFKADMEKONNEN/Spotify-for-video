import 'package:dartz/dartz.dart';
import 'package:spotify/data/models/auth/user_auth_model.dart';
import 'package:spotify/data/sources/local_service/auth_local_cache_service_impl.dart';
import 'package:spotify/domain/entities/auth/user_auth_entity.dart';
import 'package:spotify/domain/repositories/local_service/auth_local_cache_repo.dart';
import 'package:spotify/service_locator.dart';

class AuthLocalCacheRepoImpl extends AuthLocalCacheRepo {
  @override
  Future<Either<String, bool>> cacheUser(UserAuthEntity user) async {
    final model = UserAuthModel(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName,
    );

    return await getIt<AuthLocalCacheService>().cacheUser(model);
  }

  @override
  Future<Either<String, UserAuthModel>> getCachedUser() async {
    return await getIt<AuthLocalCacheService>().getCachedUser();
  }

  @override
  Future<Either<String, bool>> clearCachedUser() async {
    return await getIt<AuthLocalCacheService>().clearCachedUser();
  }
}
