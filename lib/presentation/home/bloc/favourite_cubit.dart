import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:spotify/common/helpers/no_params.dart';
import 'package:spotify/data/models/favourite/favourute_params.dart';
import 'package:spotify/domain/entities/favourite/favourite_entity.dart';
import 'package:spotify/domain/usecases/favourite/add_play_list_usecase.dart';
import 'package:spotify/domain/usecases/favourite/delete_play_list_usecase.dart';
import 'package:spotify/domain/usecases/favourite/get_play_list_collection_usecase.dart';
import 'package:spotify/domain/usecases/favourite/get_play_list_usecase.dart';
import 'package:spotify/presentation/home/bloc/favourite_state.dart';
import 'package:spotify/service_locator.dart';

class FavouriteCubit extends Cubit<FavouriteState> {
  FavouriteCubit() : super(FavouriteLoading());

  Future<void> getFavourite(String favouriteId) async {
    emit(FavouriteLoading());
    final req = FavouriteParams(favouriteId: favouriteId);
    var res = await getIt<GetFavouriteUsecase>().call(req);
    res.fold(
      (l) => emit(FavouriteLoadFailure(failure: l.toString())),
      (r) => emit(FavouriteLoaded(songs: [r])),
    );
  }

  Future<void> getFavouriteCollection() async {
    emit(FavouriteLoading());
    try {
      final res = await getIt<GetFavouriteCollectionUsecase>().call(NoParams());
      res.fold(
        (l) {
          emit(FavouriteLoadFailure(failure: l.toString()));
        },
        (r) {
          emit(FavouriteLoaded(songs: r));
        },
      );
    } catch (e) {
      emit(FavouriteLoadFailure(failure: e.toString()));
    }
  }

  Future<void> addFavourite(FavouriteEntity param) async {
    emit(FavouriteLoading());

    final req = FavouriteEntity(
      id: param.id,
      title: param.title,
      description: param.description,
      publishedAt: param.publishedAt,
      thumbnailUrl: param.thumbnailUrl,
      createdAt: DateTime.now(),
    );

    final res = await getIt<AddFavouriteUsecase>().call(req);
    await getFavouriteCollection();
    res.fold(
      (l) {
        // print("❌ Add failed: $l");
        emit(FavouriteLoadFailure(failure: l.toString()));
      },
      (r) {
        // print("✅ Add success: ${param.title}");
      },
    );
  }

  Future<void> deleteFavourite(String favouriteId) async {
    emit(FavouriteLoading());
    final req = FavouriteParams(favouriteId: favouriteId);
    final res = await getIt<DeleteFavouriteUsecase>().call(req);
    await getFavouriteCollection();

    res.fold(
      (l) {
        // print("Delete failed: $l");
        emit(FavouriteLoadFailure(failure: l.toString()));
      },
      (r) {
        // print("Delete success: $favouriteId");
      },
    );
  }
}

// class PlayListCubit extends Cubit<PlayListState> {
//   PlayListCubit() : super(PlayListLoading());
//   Future<void> getPlayList(String favouriteId) async {
//     final req = PlayListParams(favouriteId: favouriteId);
//     var res = await getIt<GetPlayListUsecase>().call(req);
//     res.fold(
//       (l) => emit(PlayListLoadFailure()),
//       (r) => emit(PlayListLoaded(songs: r)),
//     );
//   }
//   Future<void> getPlayListCollection() async {
//     try {
//       final res = await getIt<GetPlayListCollectionUsecase>().call(NoParams());
//       res.fold(
//         (l) => emit(PlayListLoadFailure()),
//         (r) => emit(PlayListLoaded(songs: r)),
//       );
//     } catch (e, st) {
//       print("Cubit crashed: $e\n$st");
//     }
//   }
//   Future<void> addPlayList(PlayListEntity param) async {
//     final req = PlayListEntity(
//       id: param.id,
//       title: param.title,
//       description: param.description,
//       publishedAt: param.publishedAt,
//       thumbnailUrl: param.thumbnailUrl,
//       createdAt: DateTime.now(),
//     );
//     var res = await getIt<AddPlayListUsecase>().call(req);
//     getIt<PlayListCubit>().getPlayListCollection();
//     res.fold(
//       (l) => emit(PlayListLoadFailure()),
//       (r) => emit(PlayListLoaded(songs: r)),
//     );
//   }
//   Future<void> deletePlayList(String favouriteId) async {
//     final req = PlayListParams(favouriteId: favouriteId);
//     var res = await getIt<DeletePlayListUsecase>().call(req);
//     res.fold(
//       (l) => emit(PlayListLoadFailure()),
//       (r) => emit(PlayListLoaded(songs: r)),
//     );
//   }
// }
