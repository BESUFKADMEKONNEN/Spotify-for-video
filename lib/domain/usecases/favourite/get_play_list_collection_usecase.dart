import 'package:dartz/dartz.dart';
import 'package:spotify/common/helpers/no_params.dart';
import 'package:spotify/core/configs/usecases/usecase.dart';
import 'package:spotify/domain/entities/favourite/favourite_entity.dart';
import 'package:spotify/domain/repositories/favourite/favourite_repo.dart';
import 'package:spotify/service_locator.dart';

// class NoParams {}

class GetFavouriteCollectionUsecase
    implements Usecase<Either<String, List<FavouriteEntity>>, NoParams> {
  @override
  Future<Either<String, List<FavouriteEntity>>> call(NoParams params) {
    return getIt<FavouriteRepo>().getFavouriteCollection();
  }
}
