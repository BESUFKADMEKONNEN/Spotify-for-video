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
    // return service.getNewVideos(param);
  }
}



  // @override
  // Future<Either<String, List<YouTubeActivityEntity>>> getNewVideos(
  //   YouTubeVideoParam param,
  // ) async {
  //   final result = await service.getNewVideos(param);
  //   return result.fold(
  //     (error) => Left(error),
  //     (models) => Right(models.map((m) => m.toEntity()).toList()),
  //   );
  // }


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
