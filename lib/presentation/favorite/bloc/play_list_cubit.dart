import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:spotify/data/models/playlist/play_list_params.dart';
import 'package:spotify/domain/entities/playlist/play_list_entity.dart';
import 'package:spotify/domain/usecases/playlist/add_play_list_usecase.dart';
import 'package:spotify/domain/usecases/playlist/delete_play_list_usecase.dart';
import 'package:spotify/domain/usecases/playlist/get_play_list_collection_usecase.dart';
import 'package:spotify/domain/usecases/playlist/get_play_list_usecase.dart';
import 'package:spotify/presentation/home/bloc/play_list_state.dart';
import 'package:spotify/service_locator.dart';

class PlayListCubit extends Cubit<PlayListState> {
  PlayListCubit() : super(PlayListLoading());

  Future<void> getPlayList(String playListId) async {
    emit(PlayListLoading());
    final req = PlayListParams(playListId: playListId);
    var res = await getIt<GetPlayListUsecase>().call(req);
    res.fold(
      (l) => emit(PlayListLoadFailure(failure: l.toString())),
      (r) => emit(PlayListLoaded(songs: [r])),
    );
  }

  Future<void> getPlayListCollection() async {
    emit(PlayListLoading());
    try {
      final res = await getIt<GetPlayListCollectionUsecase>().call(NoParams());
      res.fold(
        (l) {
          emit(PlayListLoadFailure(failure: l.toString()));
        },
        (r) {
          emit(PlayListLoaded(songs: r));
        },
      );
    } catch (e) {
      emit(PlayListLoadFailure(failure: e.toString()));
    }
  }

  Future<void> addPlayList(PlayListEntity param) async {
    emit(PlayListLoading());

    final req = PlayListEntity(
      id: param.id,
      title: param.title,
      description: param.description,
      publishedAt: param.publishedAt,
      thumbnailUrl: param.thumbnailUrl,
      createdAt: DateTime.now(),
    );

    final res = await getIt<AddPlayListUsecase>().call(req);
    await getPlayListCollection();
    res.fold(
      (l) {
        print("❌ Add failed: $l");
        emit(PlayListLoadFailure(failure: l.toString()));
      },
      (r) {
        print("✅ Add success: ${param.title}");
      },
    );
  }

  Future<void> deletePlayList(String playListId) async {
    emit(PlayListLoading());
    final req = PlayListParams(playListId: playListId);
    final res = await getIt<DeletePlayListUsecase>().call(req);
    await getPlayListCollection();

    res.fold(
      (l) {
        print("Delete failed: $l");
        emit(PlayListLoadFailure(failure: l.toString()));
      },
      (r) {
        print("Delete success: $playListId");
      },
    );
  }
}

// class PlayListCubit extends Cubit<PlayListState> {
//   PlayListCubit() : super(PlayListLoading());
//   Future<void> getPlayList(String playListId) async {
//     final req = PlayListParams(playListId: playListId);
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
//   Future<void> deletePlayList(String playListId) async {
//     final req = PlayListParams(playListId: playListId);
//     var res = await getIt<DeletePlayListUsecase>().call(req);
//     res.fold(
//       (l) => emit(PlayListLoadFailure()),
//       (r) => emit(PlayListLoaded(songs: r)),
//     );
//   }
// }
