import 'package:dartz/dartz.dart';
import 'package:spotify/data/models/favourite/favourute_params.dart';
import 'package:spotify/domain/entities/favourite/favourite_entity.dart';

abstract class FavouriteRepo {
  Future<Either<String, FavouriteEntity>> addFavourite(FavouriteEntity param);
  Future<Either> getFavourite(FavouriteParams param);
  Future<Either<String, List<FavouriteEntity>>> getFavouriteCollection();
  Future<Either> deleteFavourite(FavouriteParams param);
}
