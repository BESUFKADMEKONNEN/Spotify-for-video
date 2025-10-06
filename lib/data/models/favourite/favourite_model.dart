import 'package:spotify/domain/entities/favourite/favourite_entity.dart';

class FavouriteModel extends FavouriteEntity {
  FavouriteModel({
    required super.id,
    required super.title,
    required super.description,
    required super.thumbnailUrl,
    required super.publishedAt,
    required super.createdAt,
  });

  factory FavouriteModel.fromJson(Map<String, dynamic> json) {
    return FavouriteModel(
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

  FavouriteEntity toEntity() {
    return FavouriteEntity(
      id: id,
      title: title,
      description: description,
      thumbnailUrl: thumbnailUrl,
      publishedAt: publishedAt,
      createdAt: createdAt,
    );
  }

  static FavouriteModel fromEntity(FavouriteEntity entity) {
    return FavouriteModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      thumbnailUrl: entity.thumbnailUrl,
      publishedAt: entity.publishedAt,
      createdAt: entity.createdAt,
    );
  }
}
