import 'package:dartz/dartz.dart';
import 'package:spotify/data/models/youtube/youtube_param.dart';
import 'package:spotify/domain/entities/youtube/youtube_entity.dart';

abstract class YouTubeVideoRepository {
  Future<Either<String, List<YouTubeActivityEntity>>> getNewVideos(
    YouTubeVideoParam param,
  );
}
