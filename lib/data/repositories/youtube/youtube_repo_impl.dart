import 'package:dartz/dartz.dart';
import 'package:spotify/data/models/youtube/youtube_param.dart';
import 'package:spotify/data/sources/youtube/youtube_service.dart';
import 'package:spotify/domain/entities/youtube/youtube_entity.dart';
import 'package:spotify/domain/repositories/youtube/youtube_repo.dart';

class YouTubeVideoRepositoryImpl extends YouTubeVideoRepository {
  final YouTubeVideoService service;

  YouTubeVideoRepositoryImpl({required this.service});

  @override
  Future<Either<String, List<YouTubeActivityEntity>>> getNewVideos(
    YouTubeVideoParam param,
  ) async {
    return service.getNewVideos(param);
  }
}

// class YouTubeVideoRepositoryImpl extends YouTubeVideoRepository {
//   final YouTubeVideoService service;

//   YouTubeVideoRepositoryImpl({required this.service});

//   @override
//   Future<Either<String, List<YouTubeActivityEntity>>> getNewVideos(
//     YouTubeVideoParam param,
//   ) async {
//     return service.getNewVideos(param);
//   }
// }
