import 'package:spotify/domain/entities/playlist/play_list_entity.dart';

class PlayListModel extends PlayListEntity {
  PlayListModel({
    required super.id,
    required super.title,
    required super.description,
    required super.thumbnailUrl,
    required super.channelTitle,
    required super.publishedAt,
  });

  // factory PlayListModel.fromJson(Map<String, dynamic> json) {
  //   return PlayListModel(
  //     id: json['id'] ?? '',
  //     title: json['title'] ?? '',
  //     description: json['description'] ?? '',
  //     thumbnailUrl: json['thumbnailUrl'] ?? '',
  //     channelTitle: json['channelTitle'] ?? '',
  //     publishedAt:
  //         json['publishedAt'] != null
  //             ? DateTime.parse(json['publishedAt'])
  //             : DateTime.now(),
  //   );
  // }
  factory PlayListModel.fromJson(Map<String, dynamic> json) {
    final snippet = json['snippet'];
    final thumbnails = snippet['thumbnails'];

    final thumb =
        thumbnails['high'] ?? thumbnails['medium'] ?? thumbnails['default'];

    return PlayListModel(
      id: json['id'],
      title: snippet['title'],
      description: snippet['description'],
      thumbnailUrl: thumb['url'],
      channelTitle: snippet['channelTitle'],
      publishedAt: DateTime.parse(snippet['publishedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'thumbnailUrl': thumbnailUrl,
      'publishedAt': publishedAt.toIso8601String(),
      'createdAt': DateTime.now().toIso8601String(),
    };
  }

  PlayListEntity toEntity() {
    return PlayListEntity(
      id: id,
      title: title,
      description: description,
      thumbnailUrl: thumbnailUrl,
      channelTitle: channelTitle,
      publishedAt: publishedAt,
    );
  }

  static PlayListModel fromEntity(PlayListEntity entity) {
    return PlayListModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      thumbnailUrl: entity.thumbnailUrl,
      channelTitle: entity.channelTitle,
      publishedAt: entity.publishedAt,
    );
  }
}
