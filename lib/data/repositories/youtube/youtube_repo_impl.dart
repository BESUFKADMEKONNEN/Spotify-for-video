import 'package:dartz/dartz.dart';
import 'package:spotify/data/models/youtube/youtube_model.dart';
import 'package:spotify/data/models/youtube/youtube_param.dart';
import 'package:spotify/data/sources/youtube/youtube_service.dart';
import 'package:spotify/domain/repositories/youtube/youtube_repo.dart';
import 'package:spotify/service_locator.dart';

class YouTubeVideoRepositoryImpl extends YouTubeVideoRepository {
  // final YouTubeVideoService service;

  YouTubeVideoRepositoryImpl();

  @override
  Future<Either<String, List<YouTubeActivityModel>>> getNewVideos(
    YouTubeVideoParam param,
  ) {
    return getIt<YouTubeVideoService>().getNewVideos(param);
  }
}
