import 'package:spotify/domain/entities/playlist/play_list_entity.dart';

abstract class PlayListState {}

class PlayListLoading extends PlayListState {}

class PlayListLoaded extends PlayListState {
  final List<PlayListEntity> songs;
  PlayListLoaded({required this.songs});
}

class PlayListLoadFailure extends PlayListState {
  final String? failure;
  PlayListLoadFailure({this.failure});
}
