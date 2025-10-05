import 'package:spotify/domain/entities/youtube/youtube_entity.dart';

abstract class GetYoutubeState {}

class GetYoutubeLoading extends GetYoutubeState {}

class GetYoutubeLoaded extends GetYoutubeState {
  final List<YouTubeActivityEntity> songs;
  GetYoutubeLoaded({required this.songs});
}

class GetYoutubeLoadFailure extends GetYoutubeState {}
