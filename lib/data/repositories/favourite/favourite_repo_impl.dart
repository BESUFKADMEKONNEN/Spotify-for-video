import 'package:dartz/dartz.dart';
import 'package:spotify/data/models/favourite/favourite_model.dart';
import 'package:spotify/data/models/favourite/favourute_params.dart';
import 'package:spotify/data/sources/favourite/favourite_firebase_service.dart';
import 'package:spotify/domain/entities/favourite/favourite_entity.dart';
import 'package:spotify/domain/repositories/favourite/favourite_repo.dart';
import 'package:spotify/service_locator.dart';

class FavouriteRepoImpl extends FavouriteRepo {
  @override
  Future<Either<String, FavouriteEntity>> addFavourite(
    FavouriteEntity param,
  ) async {
    final model = FavouriteModel.fromEntity(param);

    final res = await getIt<FavouriteFirebaseService>().addFavourite(model);
    return res.fold((l) => Left(l), (r) => Right(r.toEntity()));
  }

  @override
  Future<Either> deleteFavourite(FavouriteParams param) async {
    return await getIt<FavouriteFirebaseService>().deleteFavourite(param);
  }

  @override
  Future<Either> getFavourite(FavouriteParams param) async {
    // return await getIt<FavouriteFirebaseService>().getFavourite(param);
    final res = await getIt<FavouriteFirebaseService>().getFavourite(param);

    return res.fold((l) => Left(l), (r) => Right(r.toEntity()));
  }

  @override
  Future<Either<String, List<FavouriteEntity>>> getFavouriteCollection() async {
    final res = await getIt<FavouriteFirebaseService>().getFavouriteCollection();

    return res.fold(
      (l) => Left(l),
      (r) => Right(r.map((model) => model.toEntity()).toList()),
    );
  }
}
