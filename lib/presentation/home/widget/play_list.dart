import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/common/helpers/is_dark_mode.dart';
import 'package:spotify/common/widgets/snackbar/dynamic_snack_bar.dart';
import 'package:spotify/core/configs/theme/app_colors.dart';
import 'package:spotify/domain/entities/favourite/favourite_entity.dart';
import 'package:spotify/domain/entities/youtube/youtube_entity.dart';
import 'package:spotify/domain/usecases/favourite/add_play_list_usecase.dart';
import 'package:spotify/presentation/home/bloc/get_youtube_cubit.dart';
import 'package:spotify/presentation/home/bloc/get_youtube_state.dart';
import 'package:spotify/presentation/home/bloc/favourite_cubit.dart';
import 'package:spotify/presentation/player/page/player.dart';
import 'package:spotify/service_locator.dart';

//
class PlayList extends StatelessWidget {
  final String channelId;
  final String? filterKey;
  final String? filterType;
  const PlayList({
    super.key,
    required this.channelId,
    this.filterKey,
    this.filterType,
  });

  @override
  Widget build(BuildContext context) {
    updateFavourite() => {
      context.read<FavouriteCubit>().getFavouriteCollection(),
    };

    return BlocProvider(
      create:
          (context) =>
              (GetYoutubeCubit()..getNewVideos(
                channelId,
                filterKey: filterKey ?? "",
                filtertype: filterType ?? "",
                maxResults: 20,
              )),
      child: BlocBuilder<GetYoutubeCubit, GetYoutubeState>(
        builder: (context, state) {
          if (state is GetYoutubeLoading) {
            return Container(
              alignment: Alignment.center,
              child: CircularProgressIndicator(),
            );
          }
          if (state is GetYoutubeLoaded) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Playlist",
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
          if (state is GetYoutubeLoadFailure) {
            // Assuming your state has this
            return Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    'Failed to load: Please Try again',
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
      ),
    );
  }

  Widget _song(List<YouTubeActivityEntity> songs) {
    return ListView.separated(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: songs.length,
      separatorBuilder: (context, index) => const SizedBox(height: 20),
      itemBuilder:
          (context, index) => InkWell(
            onTap: () async {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) => Player(currentIndex: index, playlist: songs),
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
                      IconButton(
                        onPressed: () async {
                          var result = await getIt
                              .call<AddFavouriteUsecase>()
                              .call(
                                FavouriteEntity(
                                  id: songs[index].id,
                                  title: songs[index].title,
                                  description: songs[index].description,
                                  publishedAt: songs[index].publishedAt,
                                  createdAt: DateTime.now(),
                                  thumbnailUrl: songs[index].thumbnailUrl,
                                ),
                              );
                          result.fold(
                            (l) {
                              ScaffoldMessenger.of(context).clearSnackBars();
                              ScaffoldMessenger.of(context).showSnackBar(
                                DynamicSnackbar.buildSnackBar(
                                  message: l,
                                  type: SnackBarType.error,
                                ),
                              );
                            },
                            (r) {
                              ScaffoldMessenger.of(context).clearSnackBars();
                              ScaffoldMessenger.of(context).showSnackBar(
                                DynamicSnackbar.buildSnackBar(
                                  message: "Play List added Sucessfully",
                                  type: SnackBarType.success,
                                ),
                              );
                            },
                          );
                        },
                        icon: Icon(
                          songs[index].isFavourite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color:
                              songs[index].isFavourite
                                  ? Colors.red
                                  : (context.isDarkMode
                                      ? Colors.grey[400]
                                      : Colors.grey),
                        ),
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
