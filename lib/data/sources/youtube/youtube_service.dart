import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:spotify/data/models/youtube/youtube_model.dart';
import 'package:spotify/data/models/youtube/youtube_param.dart';
import 'package:spotify/domain/entities/youtube/youtube_entity.dart';

abstract class YouTubeVideoService {
  Future<Either<String, List<YouTubeActivityEntity>>> getNewVideos(
    YouTubeVideoParam param,
  );
}

class YouTubeVideoServiceImpl extends YouTubeVideoService {
  final String apiKey;

  YouTubeVideoServiceImpl({required this.apiKey});

  @override
  Future<Either<String, List<YouTubeActivityEntity>>> getNewVideos(
    YouTubeVideoParam param,
  ) async {
    final url = Uri.https('www.googleapis.com', '/youtube/v3/activities', {
      'part': 'snippet,contentDetails',
      'channelId': param.channelId,
      'maxResults': param.maxResults.toString(),
      'key': apiKey,
    });

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final items = jsonData['items'] as List;

        final entities =
            items
                .map((item) => YouTubeActivityModel.fromJson(item).toEntity())
                .toList();

        print("youtube2 ${entities[0]}");

        return Right(entities);
      } else {
        return Left('Error ${response.statusCode}: ${response.reasonPhrase}');
      }
    } catch (e) {
      return Left('Exception: $e');
    }
  }
}
