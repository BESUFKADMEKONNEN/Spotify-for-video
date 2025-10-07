class YouTubeActivityEntity {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final String channelTitle;
  final DateTime publishedAt;
  final String type;
  bool isFavourite;
  YouTubeActivityEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.channelTitle,
    required this.publishedAt,
    required this.type,
    this.isFavourite = false,
  });
}
