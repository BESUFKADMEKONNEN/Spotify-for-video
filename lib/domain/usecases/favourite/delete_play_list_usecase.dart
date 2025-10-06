import 'package:dartz/dartz.dart';
import 'package:spotify/core/configs/usecases/usecase.dart';
import 'package:spotify/data/models/favourite/favourute_params.dart';
import 'package:spotify/domain/repositories/favourite/favourite_repo.dart';
import 'package:spotify/service_locator.dart';

class DeleteFavouriteUsecase implements Usecase<Either, FavouriteParams> {
  @override
  Future<Either> call(FavouriteParams params) {
    return getIt<FavouriteRepo>().deleteFavourite(params);
  }
}
