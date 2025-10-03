import 'package:dartz/dartz.dart';
import 'package:spotify/data/models/playlist/play_list_params.dart';
import 'package:spotify/domain/entities/playlist/Play_list_entity.dart';

abstract class PlayListRepo {
  Future<Either<String, PlayListEntity>> addPlayList(PlayListEntity param);
  Future<Either> getPlayList(PlayListParams param);
  Future<Either<String, List<PlayListEntity>>> getPlayListColllection();
  Future<Either> deletePlayList(PlayListParams param);
}
