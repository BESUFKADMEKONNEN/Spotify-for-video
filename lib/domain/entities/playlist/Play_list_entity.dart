class PlayListEntity {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final DateTime publishedAt;
  final DateTime createdAt;

  PlayListEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.publishedAt,
    required this.createdAt,
  });
  
  PlayListEntity copyWith({
    String? id,
    String? title,
    String? description,
    String? thumbnailUrl,
    DateTime? publishedAt,
    DateTime? createdAt,
  }) {
    return PlayListEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      publishedAt: publishedAt ?? this.publishedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
