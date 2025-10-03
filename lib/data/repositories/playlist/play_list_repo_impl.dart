import 'package:dartz/dartz.dart';
import 'package:spotify/data/models/playlist/play_list_model.dart';
import 'package:spotify/data/models/playlist/play_list_params.dart';
import 'package:spotify/data/sources/playlist/play_list_firebase_service.dart';
import 'package:spotify/domain/entities/playlist/Play_list_entity.dart';
import 'package:spotify/domain/repositories/playlist/play_list_repo.dart';
import 'package:spotify/service_locator.dart';

class PlayListRepoImpl extends PlayListRepo {
  @override
  Future<Either<String, PlayListEntity>> addPlayList(
    PlayListEntity param,
  ) async {
    final model = PlayListModel.fromEntity(param);

    final res = await getIt<PlayListFirebaseService>().addPlayList(model);
    return res.fold((l) => Left(l), (r) => Right(r.toEntity()));
  }

  @override
  Future<Either> deletePlayList(PlayListParams param) async {
    return await getIt<PlayListFirebaseService>().deletePlayList(param);

    // final res = await getIt<PlayListFirebaseService>().deletePlayList(param);

    // return res.fold(
    //   (l) => Left(l),
    //   (r) => Right(r.toEntity()), // ✅ return entity after deletion
    // );
  }

  @override
  Future<Either> getPlayList(PlayListParams param) async {
    // return await getIt<PlayListFirebaseService>().getPlayList(param);
    final res = await getIt<PlayListFirebaseService>().getPlayList(param);

    return res.fold((l) => Left(l), (r) => Right(r.toEntity()));
  }

  @override
  Future<Either<String, List<PlayListEntity>>> getPlayListColllection() async {
    print("Repo impl: fetching playlists...😚");
    final res = await getIt<PlayListFirebaseService>().getPlayListCollection();
    return res.fold(
      (l) => Left(l),
      (r) => Right(r.map((model) => model.toEntity()).toList()),
    );
  }

  // @override
  // Future<Either<String, List<PlayListEntity>>> getPlayListColllection() async {
  //   // return await getIt<PlayListFirebaseService>().getPlayListCollection();
  //   print("Repo impl: fetching playlists...");
  //   final res = await getIt<PlayListFirebaseService>().getPlayListCollection();
  //   return res.fold(
  //     (l) => Left(l),
  //     (r) => Right(r.map((model) => model.toEntity()).toList()),
  //   );
  // }
}
