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
    print("PlayList widget building ✅");
    return BlocProvider(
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
