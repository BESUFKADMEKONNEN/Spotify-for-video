import 'package:dartz/dartz.dart';
import 'package:spotify/core/configs/usecases/usecase.dart';
import 'package:spotify/domain/entities/auth/user_auth_entity.dart';
import 'package:spotify/domain/repositories/local_service/auth_local_cache_repo.dart';
import 'package:spotify/service_locator.dart';

class CacheUserUsecase
    implements Usecase<Either<String, bool>, UserAuthEntity> {
  @override
  Future<Either<String, bool>> call(UserAuthEntity params) async {
    return await getIt<AuthLocalCacheRepo>().cacheUser(params);
  }
}
