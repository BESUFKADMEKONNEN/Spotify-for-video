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

  // Widget _songCover(BuildContext context) {
  //   return SizedBox(
  //     height: MediaQuery.of(context).size.height / 2,
  //     width: double.infinity,
  //     child: Stack(
  //       children: [
  //         Positioned.fill(
  //           child: ClipRRect(
  //             borderRadius: BorderRadius.circular(50),
  //             child: Image.network(
  //               songEntity.thumbnailUrl,
  //               width: double.infinity,
  //               fit: BoxFit.cover,
  //               errorBuilder: (context, error, stackTrace) {
  //                 return Container(
  //                   height: MediaQuery.of(context).size.height / 2,
  //                   color: Colors.grey.shade800,
  //                   child: Icon(
  //                     Icons.music_note_rounded,
  //                     color: Colors.white,
  //                     size: 400,
  //                   ),
  //                 );
  //               },
  //               loadingBuilder: (context, child, loadingProgress) {
  //                 if (loadingProgress == null) return child;
  //                 return Container(
  //                   height: MediaQuery.of(context).size.height / 2,
  //                   color: Colors.grey.shade900,
  //                   child: const Center(child: CircularProgressIndicator()),
  //                 );
  //               },
  //             ),
  //           ),
  //         ),
  //         Align(
  //           alignment: Alignment.center,
  //           child: GestureDetector(
  //             onTap: () {
  //               Navigator.push(
  //                 context,
  //                 MaterialPageRoute(
  //                   builder: (_) => YoutubePlayerScreen(videoId: songEntity.id),
  //                 ),
  //               );
  //             },
  //             child: Container(
  //               height: 80,
  //               width: 80,
  //               decoration: BoxDecoration(
  //                 shape: BoxShape.circle,
  //                 color:
  //                     context.isDarkMode
  //                         ? AppColors.darkGrey
  //                         : Color(0xffE6E6E6),
  //               ),
  //               child: Icon(
  //                 Icons.play_arrow_rounded,
  //                 size: 60,
  //                 color:
  //                     context.isDarkMode
  //                         ? Color(0xff959595)
  //                         : Color(0xff555555),
  //               ),
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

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
                    channelTitle: songEntity.channelTitle,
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
                  },r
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

  // Widget _songCover(BuildContext context) {
  //   return Container(
  //     height: MediaQuery.of(context).size.height / 2,
  //     decoration: BoxDecoration(
  //       borderRadius: BorderRadius.circular(30),
  //       image: DecorationImage(
  //         fit: BoxFit.cover,
  //         image: NetworkImage(songEntity.thumbnailUrl, scale: 1),
  //       ),
  //     ),
  //   );
  // }

  // Widget _songDetail(BuildContext context) {
  //   return Column(
  //     children: [
  //       (Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         children: [
  //           Expanded(
  //             child: Column(
  //               children: [
  //                 Text(
  //                   songEntity.title,
  //                   maxLines: 2,
  //                   overflow: TextOverflow.ellipsis,
  //                   style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
  //                 ),
  //                 Text(
  //                   'Published at: ${DateFormat('EEE MMM dd, yyyy').format(songEntity.publishedAt)}',
  //                   maxLines: 1,
  //                   overflow: TextOverflow.ellipsis,
  //                   style: TextStyle(
  //                     fontWeight: FontWeight.w200,
  //                     fontSize: 12,
  //                     color:
  //                         context.isDarkMode
  //                             ? AppColors.darkGrey
  //                             : AppColors.grey,
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //           const Spacer(),

  //           Expanded(
  //             flex: 0,
  //             child: Row(
  //               mainAxisAlignment: MainAxisAlignment.end,
  //               children: [
  //                 const SizedBox(width: 1),
  //                 Icon(
  //                   size: 36,
  //                   Icons.favorite_border,
  //                   color:
  //                       context.isDarkMode
  //                           ? AppColors.darkGrey
  //                           : AppColors.grey,
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ],
  //       )),
  //       const SizedBox(height: 10),
  //       Text(
  //         songEntity.description,
  //         style: TextStyle(
  //           fontSize: 14,
  //           color:
  //               context.isDarkMode ? const Color(0xFF8F8888) : AppColors.grey,
  //         ),
  //       ),
  //     ],
  //   );
  // }
}
