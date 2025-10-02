class YouTubeVideoParam {
  final String channelId;
  final int maxResults;
  final String? filterKey;
  final String? filtertype;

  YouTubeVideoParam({
    required this.channelId,
    this.maxResults = 10,
    this.filterKey,
    this.filtertype,
  });
}
