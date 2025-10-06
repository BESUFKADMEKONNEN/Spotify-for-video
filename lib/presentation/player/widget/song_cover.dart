import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:spotify/common/helpers/is_dark_mode.dart';
import 'package:spotify/common/widgets/snackbar/dynamic_snack_bar.dart';
import 'package:spotify/core/configs/theme/app_colors.dart';
import 'package:spotify/domain/entities/favourite/favourite_entity.dart';
import 'package:spotify/domain/usecases/favourite/add_play_list_usecase.dart';
import 'package:spotify/service_locator.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class SongCover extends StatefulWidget {
  final List<FavouriteEntity> playlist;
  final int current;
  const SongCover({super.key, required this.current, required this.playlist});

  @override
  State<SongCover> createState() => _SongCoverState();
}

class _SongCoverState extends State<SongCover> {
  bool firstLoad = true;
  bool isPlaying = false;
  bool showPlayIcon = false;
  late YoutubePlayerController _controller;
  late int currentIndex;
  late FavouriteEntity currentMusic;

  @override
  void initState() {
    super.initState();
    // firstLoad = true;
    currentIndex = widget.current;
    currentMusic = widget.playlist[currentIndex];
    _controller = YoutubePlayerController(
      initialVideoId: currentMusic.id,
      flags: const YoutubePlayerFlags(autoPlay: true, mute: false),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    if (isPlaying) {
      _controller.pause();
    } else {
      _controller.play();
    }
    setState(() {
      isPlaying = !isPlaying;
      showPlayIcon = true;
      firstLoad = false;
    });
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) setState(() => showPlayIcon = false);
    });
  }

  void _next() {
    if (currentIndex < widget.playlist.length - 1) {
      currentIndex++;
      currentMusic = widget.playlist[currentIndex];

      // destroy
      _controller.pause();
      _controller.dispose();

      // create
      _controller = YoutubePlayerController(
        initialVideoId: currentMusic.id,
        flags: const YoutubePlayerFlags(autoPlay: false, mute: false),
      );

      setState(() {
        isPlaying = false;
        showPlayIcon = true;
        firstLoad = true;
      });

      Future.delayed(const Duration(milliseconds: 800), () {
        if (mounted) setState(() => showPlayIcon = false);
      });
    }
  }

  void _previous() {
    if (currentIndex > 0) {
      currentIndex--;
      currentMusic = widget.playlist[currentIndex];

      // destroy
      _controller.pause();
      _controller.dispose();

      // create
      _controller = YoutubePlayerController(
        initialVideoId: currentMusic.id,
        flags: const YoutubePlayerFlags(autoPlay: false, mute: false),
      );

      setState(() {
        isPlaying = false;
        showPlayIcon = true;
        firstLoad = true;
      });

      Future.delayed(const Duration(milliseconds: 800), () {
        if (mounted) setState(() => showPlayIcon = false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [_youtubePlayer(), _musicDetail(context)]);
  }

  Widget _youtubePlayer() {
    final height = MediaQuery.of(context).size.height / 2;
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        children: [
          if (!firstLoad)
            Positioned.fill(
              child: YoutubePlayer(
                controller: _controller,
                showVideoProgressIndicator: true,
                progressIndicatorColor: Colors.red,
                progressColors: const ProgressBarColors(
                  playedColor: Colors.red,
                  handleColor: Colors.redAccent,
                ),
              ),
            ),
          if (firstLoad)
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(50),
                child: FittedBox(
                  fit: BoxFit.cover,
                  child: Image.network(
                    currentMusic.thumbnailUrl,
                    width: double.infinity,
                    height: height,
                  ),
                ),
              ),
            ),
          if (showPlayIcon)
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
                  isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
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
    );
  }

  Widget _musicDetail(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currentMusic.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Published: ${DateFormat('EEE, MMM dd yyyy').format(currentMusic.publishedAt)}',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                      color:
                          context.isDarkMode
                              ? AppColors.darkGrey
                              : AppColors.grey,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () async {
                var result = await getIt.call<AddFavouriteUsecase>().call(
                  FavouriteEntity(
                    id: currentMusic.id,
                    title: currentMusic.title,
                    description: currentMusic.description,
                    publishedAt: currentMusic.publishedAt,
                    createdAt: DateTime.now(),
                    thumbnailUrl: currentMusic.thumbnailUrl,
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
                Icons.favorite_border,
                size: 28,
                color: context.isDarkMode ? AppColors.grey : AppColors.darkGrey,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              color: context.isDarkMode ? AppColors.grey : AppColors.darkGrey,
              icon: const Icon(Icons.skip_previous, size: 40),
              onPressed: currentIndex > 0 ? _previous : null,
            ),
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary,
              ),
              child: IconButton(
                icon: Icon(
                  isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  size: 40,
                ),
                onPressed: () => _togglePlayPause(),
              ),
            ),
            IconButton(
              disabledColor:
                  context.isDarkMode ? AppColors.grey : AppColors.darkGrey,
              icon: const Icon(Icons.skip_next, size: 40),
              onPressed:
                  currentIndex < widget.playlist.length - 1 ? _next : null,
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          currentMusic.description,
          style: TextStyle(
            fontSize: 14,
            height: 1.4,
            color:
                context.isDarkMode ? const Color(0xFF9E9E9E) : AppColors.grey,
          ),
        ),
      ],
    );
  }
}
