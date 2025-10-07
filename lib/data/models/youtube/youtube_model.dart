import 'package:spotify/domain/entities/youtube/youtube_entity.dart';

class YouTubeActivityModel extends YouTubeActivityEntity {
  YouTubeActivityModel({
    required super.id,
    required super.title,
    required super.description,
    required super.thumbnailUrl,
    required super.channelTitle,
    required super.publishedAt,
    required super.type,
    super.isFavourite,
  });

  factory YouTubeActivityModel.fromJson(Map<String, dynamic> json) {
    final snippet = json['snippet'];
    final thumbnails = snippet['thumbnails'];
    final defaultThumb =
        thumbnails['default'] ?? thumbnails['medium'] ?? thumbnails['high'];
    final contentDetails = json['contentDetails'];

    String videoId = '';
    if (contentDetails['upload'] != null) {
      videoId = contentDetails['upload']['videoId'];
    } else if (contentDetails['playlistItem'] != null) {
      videoId = contentDetails['playlistItem']['resourceId']['videoId'];
    }

    return YouTubeActivityModel(
      // id: json['id'],
      id: videoId,
      title: snippet['title'],
      description: snippet['description'],
      thumbnailUrl: defaultThumb['url'],
      channelTitle: snippet['channelTitle'],
      publishedAt: DateTime.parse(snippet['publishedAt']),
      type: snippet['type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'thumbnailUrl': thumbnailUrl,
      'publishedAt': publishedAt,
    };
  }

  YouTubeActivityEntity toEntity() {
    return YouTubeActivityEntity(
      id: id,
      title: title,
      description: description,
      thumbnailUrl: thumbnailUrl,
      channelTitle: channelTitle,
      publishedAt: publishedAt,
      type: type,
      isFavourite: false,
    );
  }

  static YouTubeActivityModel fromEntity(YouTubeActivityEntity entity) {
    return YouTubeActivityModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      thumbnailUrl: entity.thumbnailUrl,
      channelTitle: entity.channelTitle,
      publishedAt: entity.publishedAt,
      type: entity.type,
    );
  }
}
