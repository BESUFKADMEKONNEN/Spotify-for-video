import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/domain/entities/youtube/youtube_entity.dart';
import 'package:spotify/presentation/home/bloc/get_youtube_cubit.dart';
import 'package:spotify/presentation/home/bloc/get_youtube_state.dart';

class NewVideos extends StatelessWidget {
  final String channelId;
  const NewVideos({super.key, required this.channelId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => (GetYoutubeCubit()..getNewVideos(channelId)),
      child: SizedBox(
        height: 200,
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
    for (var i = 0; i < songs.length; i++) {
      print("index2 $i");
      print("🎬 Index $i");
      print("   ▶ Title: ${songs[i].title}");
      print("   ▶ type: ${songs[i].type}");
      print("   channelTitle: ${songs[i].channelTitle}");
      print("   📸 Thumbnail: ${songs[i].thumbnailUrl}");
      print("   🆔 Id: ${songs[i].id}");
    }
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemBuilder:
          (context, index) => SizedBox(
            width: 160,
            child: Column(
              children: [
                Container(
                  height: 160,
                  width: 160,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage(songs[index].thumbnailUrl),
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
      separatorBuilder: (context, index) => const SizedBox(width: 14),
      itemCount: songs.length,
    );
  }
}
