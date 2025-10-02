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
  });

  factory YouTubeActivityModel.fromJson(Map<String, dynamic> json) {
    final snippet = json['snippet'];
    final thumbnails = snippet['thumbnails'];
    final defaultThumb =
        thumbnails['default'] ?? thumbnails['medium'] ?? thumbnails['high'];

    return YouTubeActivityModel(
      id: json['id'],
      title: snippet['title'],
      description: snippet['description'],
      thumbnailUrl: defaultThumb['url'],
      channelTitle: snippet['channelTitle'],
      publishedAt: DateTime.parse(snippet['publishedAt']),
      type: snippet['type'],
    );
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
    );
  }
}

// import 'package:spotify/domain/entities/youtube/youtube_entity.dart';

// class YouTubeActivityModel {
//   final String id;
//   final String title;
//   final String description;
//   final String thumbnailUrl;
//   final String channelTitle;
//   final DateTime publishedAt;
//   final String type;

//   YouTubeActivityModel({
//     required this.id,
//     required this.title,
//     required this.description,
//     required this.thumbnailUrl,
//     required this.channelTitle,
//     required this.publishedAt,
//     required this.type,
//   });

//   factory YouTubeActivityModel.fromJson(Map<String, dynamic> json) {
//     final snippet = json['snippet'];
//     final thumbnails = snippet['thumbnails'];
//     final defaultThumb =
//         thumbnails['default'] ?? thumbnails['medium'] ?? thumbnails['high'];

//     return YouTubeActivityModel(
//       id: json['id'],
//       title: snippet['title'],
//       description: snippet['description'],
//       thumbnailUrl: defaultThumb['url'],
//       channelTitle: snippet['channelTitle'],
//       publishedAt: DateTime.parse(snippet['publishedAt']),
//       type: snippet['type'],
//     );
//   }
// }

// extension YouTubeActivityModelX on YouTubeActivityModel {
//   YouTubeActivityEntity toEntity() {
//     return YouTubeActivityEntity(
//       id: id,
//       title: title,
//       description: description,
//       thumbnailUrl: thumbnailUrl,
//       channelTitle: channelTitle,
//       publishedAt: publishedAt,
//       type: type,
//     );
//   }
// }
