import 'package:spotify/domain/entities/playlist/play_list_entity.dart';

class PlayListModel extends PlayListEntity {
  PlayListModel({
    required super.id,
    required super.title,
    required super.description,
    required super.thumbnailUrl,
    required super.publishedAt,
    required super.createdAt,
  });

  factory PlayListModel.fromJson(Map<String, dynamic> json) {
    return PlayListModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      thumbnailUrl: json['thumbnailUrl'],
      createdAt: DateTime.parse(json['createdAt']),
      publishedAt: DateTime.parse(json['publishedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'thumbnailUrl': thumbnailUrl,
      'publishedAt': publishedAt.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  PlayListEntity toEntity() {
    return PlayListEntity(
      id: id,
      title: title,
      description: description,
      thumbnailUrl: thumbnailUrl,
      publishedAt: publishedAt,
      createdAt: createdAt,
    );
  }

  static PlayListModel fromEntity(PlayListEntity entity) {
    return PlayListModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      thumbnailUrl: entity.thumbnailUrl,
      publishedAt: entity.publishedAt,
      createdAt: entity.createdAt,
    );
  }
}
