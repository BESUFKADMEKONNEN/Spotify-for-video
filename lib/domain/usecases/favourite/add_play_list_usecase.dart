import 'package:dartz/dartz.dart';
import 'package:spotify/core/configs/usecases/usecase.dart';
import 'package:spotify/domain/entities/favourite/favourite_entity.dart';
import 'package:spotify/domain/repositories/favourite/favourite_repo.dart';
import 'package:spotify/service_locator.dart';

class AddFavouriteUsecase implements Usecase<Either, FavouriteEntity> {
  @override
  Future<Either> call(FavouriteEntity params) {
    return getIt<FavouriteRepo>().addFavourite(params);
  }
}
