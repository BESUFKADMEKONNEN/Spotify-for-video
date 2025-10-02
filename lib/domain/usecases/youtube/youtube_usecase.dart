import 'package:dartz/dartz.dart';
import 'package:spotify/data/models/youtube/youtube_param.dart';
import 'package:spotify/domain/entities/youtube/youtube_entity.dart';
import 'package:spotify/domain/repositories/youtube/youtube_repo.dart';

class GetYouTubeVideosUsecase {
  final YouTubeVideoRepository repository;

  GetYouTubeVideosUsecase(this.repository);

  Future<Either<String, List<YouTubeActivityEntity>>> call(
    YouTubeVideoParam param,
  ) {
    return repository.getNewVideos(param);
  }
}
