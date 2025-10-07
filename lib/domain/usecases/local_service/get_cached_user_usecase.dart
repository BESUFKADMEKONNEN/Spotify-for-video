import 'package:dartz/dartz.dart';
import 'package:spotify/common/helpers/no_params.dart';
import 'package:spotify/core/configs/usecases/usecase.dart';
import 'package:spotify/domain/entities/auth/user_auth_entity.dart';
import 'package:spotify/domain/repositories/local_service/auth_local_cache_repo.dart';
import 'package:spotify/service_locator.dart';

class GetCachedUserUsecase implements Usecase<Either, NoParams> {
  @override
  Future<Either<String, UserAuthEntity>> call(NoParams params) async {
    return await getIt<AuthLocalCacheRepo>().getCachedUser();
  }
}
