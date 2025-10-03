import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/common/helpers/is_dark_mode.dart';
import 'package:spotify/core/configs/theme/app_colors.dart';
import 'package:spotify/domain/entities/playlist/Play_list_entity.dart';
import 'package:spotify/presentation/home/bloc/play_list_cubit.dart';
import 'package:spotify/presentation/home/bloc/play_list_state.dart';

class PlayList extends StatefulWidget {
  const PlayList({super.key});

  @override
  State<PlayList> createState() => _PlayListState();
}

class _PlayListState extends State<PlayList> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // create: (context) => PlayListCubit()..getPlayListCollection(),
      create: (context) => PlayListCubit()..getPlayListCollection(),

      child: BlocBuilder<PlayListCubit, PlayListState>(
        builder: (context, state) {
          print("sta: $state");
          if (state is PlayListLoading) {
            return Container(
              alignment: Alignment.center,
              child: CircularProgressIndicator(),
            );
          }
          if (state is PlayListLoaded) {
            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text("Play List"), Text("See more")],
                ),
                const SizedBox(height: 20),
                _song(state.songs),
              ],
            );
          }

          return Container();
        },
      ),
    );
  }

  Widget _song(List<PlayListEntity> songs) {
    print("len: ${songs.length}");
    return ListView.separated(
      shrinkWrap: true,
      itemCount: songs.length,
      separatorBuilder: (context, index) => const SizedBox(height: 20),
      itemBuilder:
          (context, index) => Row(
            children: [
              Row(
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
                ],
              ),
            ],
          ),
    );
  }
}


// class PlayList extends StatefulWidget {
//   const PlayList({super.key});

//   @override
//   State<PlayList> createState() => _PlayListState();
// }

// class _PlayListState extends State<PlayList> {
//   @override
//   Widget build(BuildContext context) {
//     print("PlayList widget building ✅");
//     return BlocProvider(
//       create: (context) => PlayListCubit()..getPlayListCollection(),
//       child: BlocBuilder<PlayListCubit, PlayListState>(
//         builder: (context, state) {
//           print("sta: $state");
//           if (state is PlayListLoading) {
//             return Container(
//               alignment: Alignment.center,
//               child: CircularProgressIndicator(),
//             );
//           }
//           if (state is PlayListLoaded) {
//             return Column(
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [Text("Play List"), Text("See more")],
//                 ),
//                 const SizedBox(height: 20),
//                 _song(state.songs),
//               ],
//             );
//           }
//           return Container();
//         },
//       ),
//     );
//   }

//   Widget _song(List<PlayListEntity> songs) {
//     print("len: ${songs.length}");
//     return ListView.separated(
//       shrinkWrap: true,
//       itemCount: songs.length,
//       separatorBuilder: (context, index) => const SizedBox(height: 20),
//       itemBuilder:
//           (context, index) => Row(
//             children: [
//               Row(
//                 children: [
//                   Container(
//                     height: 45,
//                     width: 45,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       color:
//                           context.isDarkMode
//                               ? AppColors.darkGrey
//                               : Color(0xffE6E6E6),
//                     ),
//                     child: Icon(
//                       Icons.play_arrow_rounded,
//                       color:
//                           context.isDarkMode
//                               ? Color(0xff959595)
//                               : Color(0xff555555),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//     );
//   }
// }


// // class PlayList extends StatelessWidget {
// //   const PlayList({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return BlocProvider(
// //       create: (_) => getIt<PlayListCubit>()..getPlayListCollection(),
// //       child: BlocBuilder<PlayListCubit, PlayListState>(
// //         builder: (context, state) {
// //           if (state is PlayListLoading)
// //             return Center(child: CircularProgressIndicator());
// //           if (state is PlayListLoaded) {
// //             if (state.songs.isEmpty) return Text("No playlists found");
// //             return _song(state.songs, context);
// //           }
// //           return SizedBox.shrink();
// //         },
// //       ),
// //     );
// //   }

// //   Widget _song(List songs, BuildContext context) {
// //     return Column(
// //       children:
// //           songs.map((song) {
// //             return Row(
// //               children: [
// //                 Container(
// //                   height: 45,
// //                   width: 45,
// //                   decoration: BoxDecoration(
// //                     shape: BoxShape.circle,
// //                     color:
// //                         context.isDarkMode
// //                             ? Colors.grey[800]
// //                             : Colors.grey[300],
// //                   ),
// //                   child: Icon(Icons.play_arrow_rounded),
// //                 ),
// //                 SizedBox(width: 10),
// //                 Text(song.title),
// //               ],
// //             );
// //           }).toList(),
// //     );
// //   }
// // }


// // class PlayList extends StatefulWidget {
// //   const PlayList({super.key});

// //   @override
// //   State<PlayList> createState() => _PlayListState();
// // }

// // class _PlayListState extends State<PlayList> {
// //   late PlayListCubit _cubit;

// //   @override
// //   void didChangeDependencies() {
// //     super.didChangeDependencies();
// //     _cubit = BlocProvider.of<PlayListCubit>(context);
// //     _cubit.getPlayListCollection();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return BlocBuilder<PlayListCubit, PlayListState>(
// //       builder: (context, state) {
// //         if (state is PlayListLoading) {
// //           return Center(child: CircularProgressIndicator());
// //         } else if (state is PlayListLoaded) {
// //           if (state.songs.isEmpty) return Text("No playlists found");
// //           return _song(state.songs, context);
// //         }

// //         return SizedBox.shrink();
// //       },
// //     );
// //   }

// //   Widget _song(List songs, BuildContext context) {
// //     return Column(
// //       children:
// //           songs.map((song) {
// //             return Row(
// //               children: [
// //                 Container(
// //                   height: 45,
// //                   width: 45,
// //                   decoration: BoxDecoration(
// //                     shape: BoxShape.circle,
// //                     color:
// //                         context.isDarkMode
// //                             ? Colors.grey[800]
// //                             : Colors.grey[300],
// //                   ),
// //                   child: Icon(Icons.play_arrow_rounded),
// //                 ),
// //                 SizedBox(width: 10),
// //                 Text(song.title),
// //               ],
// //             );
// //           }).toList(),
// //     );
// //   }

// //   // Widget _song(List songs, BuildContext context) {
// //   //   return Column(
// //   //     children:
// //   //         songs.map((song) {
// //   //           return Row(
// //   //             children: [
// //   //               Container(
// //   //                 height: 45,
// //   //                 width: 45,
// //   //                 decoration: BoxDecoration(
// //   //                   shape: BoxShape.circle,
// //   //                   color:
// //   //                       context.isDarkMode
// //   //                           ? Colors.grey[800]
// //   //                           : Colors.grey[300],
// //   //                 ),
// //   //                 child: Icon(Icons.play_arrow_rounded),
// //   //               ),
// //   //               SizedBox(width: 10),
// //   //               Text(song.title),
// //   //             ],
// //   //           );
// //   //         }).toList(),
// //   //   );
// //   // }
// // }






// // class PlayList extends StatefulWidget {
// //   const PlayList({super.key});

// //   @override
// //   State<PlayList> createState() => _PlayListState();
// // }

// // class _PlayListState extends State<PlayList> {
  
// //   @override
// //   Widget build(BuildContext context) {
// //     print("PlayList widget building ✅");
// //     return BlocProvider(
// //       create: (context) => PlayListCubit()..getPlayListCollection(),
// //       child: BlocBuilder<PlayListCubit, PlayListState>(
// //         builder: (context, state) {
// //           print("sta: $state");
// //           if (state is PlayListLoading) {
// //             return Container(
// //               alignment: Alignment.center,
// //               child: CircularProgressIndicator(),
// //             );
// //           }
// //           if (state is PlayListLoaded) {
// //             return Column(
// //               children: [
// //                 Row(
// //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                   children: [Text("Play List"), Text("See more")],
// //                 ),
// //                 const SizedBox(height: 20),
// //                 _song(state.songs),
// //               ],
// //             );
// //           }
// //           return Container();
// //         },
// //       ),
// //     );
// //   }

// //   Widget _song(List<PlayListEntity> songs) {
// //     print("len: ${songs.length}");
// //     return ListView.separated(
// //       shrinkWrap: true,
// //       itemCount: songs.length,
// //       separatorBuilder: (context, index) => const SizedBox(height: 20),
// //       itemBuilder:
// //           (context, index) => Row(
// //             children: [
// //               Row(
// //                 children: [
// //                   Container(
// //                     height: 45,
// //                     width: 45,
// //                     decoration: BoxDecoration(
// //                       shape: BoxShape.circle,
// //                       color:
// //                           context.isDarkMode
// //                               ? AppColors.darkGrey
// //                               : Color(0xffE6E6E6),
// //                     ),
// //                     child: Icon(
// //                       Icons.play_arrow_rounded,
// //                       color:
// //                           context.isDarkMode
// //                               ? Color(0xff959595)
// //                               : Color(0xff555555),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ],
// //           ),
// //     );
// //   }
// // }
