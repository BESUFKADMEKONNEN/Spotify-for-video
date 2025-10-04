import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/common/helpers/is_dark_mode.dart';
import 'package:spotify/core/configs/theme/app_colors.dart';
import 'package:spotify/domain/entities/playlist/play_list_entity.dart';
import 'package:spotify/domain/entities/youtube/youtube_entity.dart';
import 'package:spotify/presentation/home/bloc/get_youtube_cubit.dart';
import 'package:spotify/presentation/home/bloc/get_youtube_state.dart';
import 'package:spotify/presentation/player/page/player.dart';

class NewVideos extends StatelessWidget {
  final String channelId;
  final String? filterKey;
  final String? filterType;
  const NewVideos({
    super.key,
    required this.channelId,
    this.filterKey,
    this.filterType,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) =>
              (GetYoutubeCubit()..getNewVideos(
                channelId,
                filterKey: filterKey ?? "",
                filtertype: filterType ?? "",
              )),
      child: SizedBox(
        height: 250,
        child: BlocBuilder<GetYoutubeCubit, GetYoutubeState>(
          builder: (context, state) {
            if (state is GetYoutubeLoading) {
              return Container(
                alignment: Alignment.center,
                child: CircularProgressIndicator(),
              );
            }
            if (state is GetYoutubeLoaded) {
              return _song(state.songs);
            }
            return Container();
          },
        ),
      ),
    );
  }

  Widget _song(List<YouTubeActivityEntity> songs) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemBuilder:
          (context, index) => InkWell(
            onTap: () async {
              var param = PlayListEntity(
                id: songs[index].id,
                title: songs[index].title,
                description: songs[index].description,
                channelTitle: songs[index].channelTitle,
                publishedAt: songs[index].publishedAt,
                thumbnailUrl: songs[index].thumbnailUrl,
              );
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Player(songEntity: param),
                ),
              );
              // var result = await getIt.call<AddPlayListUsecase>().call(
              //   PlayListEntity(
              //     id: songs[index].id,
              //     title: songs[index].title,
              //     description: songs[index].description,
              //     publishedAt: songs[index].publishedAt,
              //     channelTitle: songs[index].channelTitle,
              //     thumbnailUrl: songs[index].thumbnailUrl,
              //   ),
              // );
              // result.fold(
              //   (l) {
              //     ScaffoldMessenger.of(context).clearSnackBars();
              //     ScaffoldMessenger.of(context).showSnackBar(
              //       DynamicSnackbar.buildSnackBar(
              //         message: l,
              //         type: SnackBarType.error,
              //       ),
              //     );
              //   },
              //   (r) {
              //     ScaffoldMessenger.of(context).clearSnackBars();
              //     ScaffoldMessenger.of(context).showSnackBar(
              //       DynamicSnackbar.buildSnackBar(
              //         message: "Play List added Sucessfully",
              //         type: SnackBarType.success,
              //       ),
              //     );
              //   },
              // );
            },
            child: SizedBox(
              width: 160,
              child: Column(
                children: [
                  Container(
                    height: 180,
                    width: 160,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage(songs[index].thumbnailUrl),
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.bottomRight,
                      child: Container(
                        height: 35,
                        width: 35,
                        transform: Matrix4.translationValues(10, 10, 0),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color:
                              context.isDarkMode
                                  ? AppColors.darkGrey
                                  : const Color(0xE6E6E6E6),
                        ),
                        child: Icon(
                          Icons.play_arrow_rounded,
                          color:
                              context.isDarkMode
                                  ? Color(0xff959595)
                                  : const Color(0xff555555),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    songs[index].title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,

                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
      separatorBuilder: (context, index) => const SizedBox(width: 14),
      itemCount: songs.length,
    );
  }
}
