import 'package:spotify/domain/entities/favourite/favourite_entity.dart';

abstract class FavouriteState {}

class FavouriteLoading extends FavouriteState {}

class FavouriteLoaded extends FavouriteState {
  final List<FavouriteEntity> songs;
  FavouriteLoaded({required this.songs});
}

class FavouriteLoadFailure extends FavouriteState {
  final String? failure;
  FavouriteLoadFailure({this.failure});
}
