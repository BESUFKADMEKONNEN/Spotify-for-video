import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:spotify/data/models/youtube/youtube_model.dart';
import 'package:spotify/data/models/youtube/youtube_param.dart';
import 'package:spotify/data/sources/favourite/favourite_firebase_service.dart';
import 'package:spotify/service_locator.dart';

abstract class YouTubeVideoService {
  Future<Either<String, List<YouTubeActivityModel>>> getNewVideos(
    YouTubeVideoParam param,
  );
}

class YouTubeVideoServiceImpl extends YouTubeVideoService {
  final String apiKey;

  YouTubeVideoServiceImpl({required this.apiKey});

  @override
  Future<Either<String, List<YouTubeActivityModel>>> getNewVideos(
    YouTubeVideoParam param,
  ) async {
    final url = Uri.https('www.googleapis.com', '/youtube/v3/activities', {
      'part': 'snippet,contentDetails',
      'channelId': param.channelId,
      'maxResults': param.maxResults.toString(),
      'order': 'relevance',
      'q': param.filterKey,
      "type": param.filtertype ?? "video",
      'key': apiKey,
    });

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final items = jsonData['items'] as List;

        final videos =
            items.map((item) => YouTubeActivityModel.fromJson(item)).toList();

        // Fetch favourites from Firebase
        Set<String> favIds = {};
        final favResult =
            await getIt<FavouriteFirebaseService>().getFavouriteCollection();
        favResult.fold(
          (l) => favIds = {},
          (r) => favIds = r.map((f) => f.id).toSet(),
        );
        
        // Map isFavourite locally
        final videosWithFav =
            videos.map((video) {
              video.isFavourite = favIds.contains(video.id);
              return video;
            }).toList();

        return Right(videosWithFav);
      } else {
        return Left('Error ${response.statusCode}: ${response.reasonPhrase}');
      }
    } catch (e) {
      return Left('Exception: $e');
    }
  }
}
