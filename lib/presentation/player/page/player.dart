import 'package:flutter/material.dart';
import 'package:spotify/common/widgets/appbar/basic_appbar.dart';
import 'package:spotify/domain/entities/youtube/youtube_entity.dart';
import 'package:spotify/presentation/player/widget/song_cover.dart';

class Player extends StatelessWidget {
  final List<YouTubeActivityEntity> playlist;
  final int currentIndex;
  const Player({super.key, required this.currentIndex, required this.playlist});

  @override
  Widget build(BuildContext context) {
    // print("my id: $currentIndex");

    return Scaffold(
      appBar: BasicAppbar(
        title: Text("Now Playing", style: TextStyle(fontSize: 18)),
        action: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.more_vert_rounded),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: [_songCoverPart(context), const SizedBox(height: 20)],
        ),
      ),
    );
  }

  Widget _songCoverPart(BuildContext context) {
    return SongCover(current: currentIndex, playlist: playlist);
  }
}
