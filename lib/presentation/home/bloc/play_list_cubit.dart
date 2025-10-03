import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:spotify/data/models/playlist/play_list_params.dart';
import 'package:spotify/domain/entities/playlist/Play_list_entity.dart';
import 'package:spotify/domain/usecases/playlist/add_play_list_usecase.dart';
import 'package:spotify/domain/usecases/playlist/delete_play_list_usecase.dart';
import 'package:spotify/domain/usecases/playlist/get_play_list_collection_usecase.dart';
import 'package:spotify/domain/usecases/playlist/get_play_list_usecase.dart';
import 'package:spotify/presentation/home/bloc/play_list_state.dart';
import 'package:spotify/service_locator.dart';

class PlayListCubit extends Cubit<PlayListState> {
  PlayListCubit() : super(PlayListLoading());

  Future<void> getPlayList(String playListId) async {
    final req = PlayListParams(playListId: playListId);
    var res = await getIt<GetPlayListUsecase>().call(req);
    res.fold(
      (l) => emit(PlayListLoadFailure()),
      (r) => emit(PlayListLoaded(songs: r)),
    );
  }

  Future<void> getPlayListCollection() async {
    try {
      print("cubit0 :res");
      final req = NoParams();

      // Check if registered
      final usecase = getIt.isRegistered<GetPlayListCollectionUsecase>();
      print("Is GetPlayListCollectionUsecase registered? $usecase");

      var res = await getIt<GetPlayListCollectionUsecase>().call(req);
      print("cubit1 :res");

      res.fold(
        (l) => emit(PlayListLoadFailure()),
        (r) => emit(PlayListLoaded(songs: r)),
      );
    } catch (e, st) {
      print("Cubit crashed: $e\n$st");
    }
  }

  // Future<void> getPlayListCollection() async {
  //   print("cubit0 :res");
  //   final req = NoParams();
  //   var res = await getIt<GetPlayListCollectionUsecase>().call(req);
  //   print("cubit1 :res");
  //   res.fold(
  //     (l) => emit(PlayListLoadFailure()),
  //     (r) => emit(PlayListLoaded(songs: r)),
  //   );
  // }

  Future<void> addPlayList(PlayListEntity param) async {
    final req = PlayListEntity(
      id: param.id,
      title: param.title,
      channelTitle: param.channelTitle,
      description: param.description,
      publishedAt: param.publishedAt,
      thumbnailUrl: param.thumbnailUrl,
    );
    var res = await getIt<AddPlayListUsecase>().call(req);
    res.fold(
      (l) => emit(PlayListLoadFailure()),
      (r) => emit(PlayListLoaded(songs: r)),
    );
  }

  Future<void> deletePlayList(String playListId) async {
    final req = PlayListParams(playListId: playListId);
    var res = await getIt<DeletePlayListUsecase>().call(req);
    res.fold(
      (l) => emit(PlayListLoadFailure()),
      (r) => emit(PlayListLoaded(songs: r)),
    );
  }
}
