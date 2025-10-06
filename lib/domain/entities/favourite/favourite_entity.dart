class FavouriteEntity {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final DateTime publishedAt;
  final DateTime createdAt;

  FavouriteEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.publishedAt,
    required this.createdAt,
  });

  FavouriteEntity copyWith({
    String? id,
    String? title,
    String? description,
    String? thumbnailUrl,
    DateTime? publishedAt,
    DateTime? createdAt,
  }) {
    return FavouriteEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      publishedAt: publishedAt ?? this.publishedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
