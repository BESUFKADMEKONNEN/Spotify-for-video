import 'package:dartz/dartz.dart';
import 'package:spotify/core/configs/usecases/usecase.dart';
import 'package:spotify/domain/entities/playlist/Play_list_entity.dart';
import 'package:spotify/domain/repositories/playlist/play_list_repo.dart';
import 'package:spotify/service_locator.dart';

class AddPlayListUsecase implements Usecase<Either, PlayListEntity> {
  @override
  Future<Either> call(PlayListEntity params) {
    return getIt<PlayListRepo>().addPlayList(params);
  }
}

