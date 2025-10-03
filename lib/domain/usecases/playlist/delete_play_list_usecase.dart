import 'package:dartz/dartz.dart';
import 'package:spotify/core/configs/usecases/usecase.dart';
import 'package:spotify/data/models/playlist/play_list_params.dart';
import 'package:spotify/domain/repositories/playlist/play_list_repo.dart';
import 'package:spotify/service_locator.dart';

class DeletePlayListUsecase implements Usecase<Either, PlayListParams> {
  @override
  Future<Either> call(PlayListParams params) {
    return getIt<PlayListRepo>().deletePlayList(params);
  }
}
