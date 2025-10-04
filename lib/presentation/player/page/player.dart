import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:spotify/common/helpers/is_dark_mode.dart';
import 'package:spotify/common/widgets/appbar/basic_appbar.dart';
import 'package:spotify/common/widgets/snackbar/dynamic_snack_bar.dart';
import 'package:spotify/core/configs/theme/app_colors.dart';
import 'package:spotify/domain/entities/playlist/play_list_entity.dart';
import 'package:spotify/domain/usecases/playlist/add_play_list_usecase.dart';
import 'package:spotify/presentation/player/widget/song_cover.dart';
import 'package:spotify/service_locator.dart';

class Player extends StatelessWidget {
  final PlayListEntity songEntity;
  const Player({super.key, required this.songEntity});

  @override
  Widget build(BuildContext context) {
    print("my id: ${songEntity.id}");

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
          children: [
            _songCoverPart(context),
            const SizedBox(height: 20),
            _songDetail(context),
          ],
        ),
      ),
    );
  }

  Widget _songCoverPart(BuildContext context) {
    return SongCover(
      videoId: songEntity.id,
      thumbnailUrl: songEntity.thumbnailUrl,
    );
  }

 
  Widget _songDetail(BuildContext context) {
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
                    songEntity.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Published: ${DateFormat('EEE, MMM dd yyyy').format(songEntity.publishedAt)}',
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
                var result = await getIt.call<AddPlayListUsecase>().call(
                  PlayListEntity(
                    id: songEntity.id,
                    title: songEntity.title,
                    description: songEntity.description,
                    publishedAt: songEntity.publishedAt,
                    createdAt: DateTime.now(),
                    thumbnailUrl: songEntity.thumbnailUrl,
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
                color: context.isDarkMode ? AppColors.darkGrey : AppColors.grey,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Description
        Text(
          songEntity.description,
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
