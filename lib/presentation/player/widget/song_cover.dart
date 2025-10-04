import 'package:flutter/material.dart';
import 'package:spotify/common/helpers/is_dark_mode.dart';
import 'package:spotify/core/configs/theme/app_colors.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class SongCover extends StatefulWidget {
  final String videoId;
  final String thumbnailUrl;

  const SongCover({
    super.key,
    required this.videoId,
    required this.thumbnailUrl,
  });

  @override
  State<SongCover> createState() => _SongCoverState();
}

class _SongCoverState extends State<SongCover> {
  bool showPlayer = false;
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(autoPlay: true, mute: false),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height / 2,
      width: double.infinity,
      child:
          showPlayer
              ? YoutubePlayer(
                controller: _controller,
                showVideoProgressIndicator: true,
                progressIndicatorColor: Colors.red,
                progressColors: const ProgressBarColors(
                  playedColor: Colors.red,
                  handleColor: Colors.redAccent,
                ),
              )
              : GestureDetector(
                onTap: () {
                  setState(() {
                    showPlayer = true;
                  });
                },
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: Image.network(
                          widget.thumbnailUrl,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: MediaQuery.of(context).size.height / 2,
                              color: Colors.grey.shade800,
                              child: Icon(
                                Icons.music_note_rounded,
                                color: Colors.white,
                                size: 400,
                              ),
                            );
                          },
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(
                              height: MediaQuery.of(context).size.height / 2,
                              color: Colors.grey.shade900,
                              child: const Center(
                                child: CircularProgressIndicator(),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Container(
                        height: 80,
                        width: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color:
                              context.isDarkMode
                                  ? AppColors.darkGrey
                                  : Color(0xffE6E6E6),
                        ),
                        child: Icon(
                          Icons.play_arrow_rounded,
                          size: 60,
                          color:
                              context.isDarkMode
                                  ? Color(0xff959595)
                                  : Color(0xff555555),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:youtube_player_flutter/youtube_player_flutter.dart';

// class SongCover extends StatefulWidget {
//   final String videoId;
//   final String thumbnailUrl;

//   const SongCover({
//     super.key,
//     required this.videoId,
//     required this.thumbnailUrl,
//   });

//   @override
//   State<SongCover> createState() => _SongCoverState();
// }

// class _SongCoverState extends State<SongCover> {
//   bool showPlayer = false;
//   late YoutubePlayerController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _controller = YoutubePlayerController(
//       initialVideoId: widget.videoId,
//       flags: const YoutubePlayerFlags(autoPlay: true, mute: false),
//     );
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: MediaQuery.of(context).size.height / 2,
//       width: double.infinity,
//       child:
//           showPlayer
//               ? YoutubePlayer(
//                 controller: _controller,
//                 showVideoProgressIndicator: true,
//                 progressIndicatorColor: Colors.red,
//                 progressColors: const ProgressBarColors(
//                   playedColor: Colors.red,
//                   handleColor: Colors.redAccent,
//                 ),
//               )
//               : GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     showPlayer = true;
//                   });
//                 },
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(50),
//                   child: Image.network(
//                     widget.thumbnailUrl,
//                     width: double.infinity,
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) {
//                       return Container(
//                         color: Colors.grey.shade800,
//                         child: const Icon(
//                           Icons.music_note_rounded,
//                           color: Colors.white,
//                           size: 60,
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ),
//     );
//   }
// }
