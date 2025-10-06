import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/common/helpers/is_dark_mode.dart';
import 'package:spotify/core/configs/theme/app_colors.dart';
import 'package:spotify/domain/entities/favourite/favourite_entity.dart';
import 'package:spotify/presentation/home/bloc/favourite_cubit.dart';
import 'package:spotify/presentation/home/bloc/favourite_state.dart';
import 'package:spotify/presentation/player/page/player.dart';

//
class PlayList extends StatelessWidget {
  const PlayList({super.key});

  @override
  Widget build(BuildContext context) {
    updateFavourite() => {context.read<FavouriteCubit>().getFavouriteCollection()};

    return BlocBuilder<FavouriteCubit, FavouriteState>(
      builder: (context, state) {
        if (state is FavouriteLoading) {
          return Container(
            alignment: Alignment.center,
            child: CircularProgressIndicator(),
          );
        }
        if (state is FavouriteLoaded) {
          if (state.songs.isEmpty) {
            return Column(
              children: [
                Container(
                  height: 200,
                  alignment: Alignment.center,
                  child: const Text(
                    'No Favourites yet. Add from videos above!',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => updateFavourite(),
                  child: const Text('Refresh'),
                ),
              ],
            );
          }
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Favourite",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      "See More",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: const Color(0xffC6C6C6),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _song(state.songs),
              ],
            ),
          );
        }
        if (state is FavouriteLoadFailure) {
          // Assuming your state has this
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text(
                  'Failed to load: ${state.failure ?? "Unknown error"}. Try again?',
                  style: TextStyle(color: Colors.red),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => updateFavourite(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }
        return Container();
      },
    );
  }

  Widget _song(List<FavouriteEntity> songs) {
    return ListView.separated(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: songs.length,
      separatorBuilder: (context, index) => const SizedBox(height: 20),
      itemBuilder:
          (context, index) => InkWell(
            onTap: () async {
              var favourite =
                  songs
                      .map(
                        (s) => FavouriteEntity(
                          id: s.id,
                          title: s.title,
                          description: s.description,
                          createdAt: DateTime.now(),
                          publishedAt: s.publishedAt,
                          thumbnailUrl: s.thumbnailUrl,
                        ),
                      )
                      .toList();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) =>
                          Player(currentIndex: index, playlist: favourite),
                ),
              );
            },
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Row(
                    children: [
                      Container(
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color:
                              context.isDarkMode
                                  ? AppColors.darkGrey
                                  : Color(0xffE6E6E6),
                        ),
                        child: Icon(
                          Icons.play_arrow_rounded,
                          color:
                              context.isDarkMode
                                  ? Color(0xff959595)
                                  : Color(0xff555555),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          songs[index].title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const SizedBox(width: 15),
                      Icon(
                        Icons.favorite_border,
                        color:
                            context.isDarkMode ? Colors.grey[400] : Colors.red,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
    );
  }
}
