import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/common/helpers/get_initials.dart';
import 'package:spotify/common/helpers/is_dark_mode.dart';
import 'package:spotify/common/widgets/appbar/basic_appbar.dart';
import 'package:spotify/common/widgets/snackbar/dynamic_snack_bar.dart';
import 'package:spotify/common/widgets/themetoggle/theme_toggle_button.dart';
import 'package:spotify/core/configs/theme/app_colors.dart';
import 'package:spotify/data/models/favourite/favourute_params.dart';
import 'package:spotify/domain/entities/favourite/favourite_entity.dart';
import 'package:spotify/domain/entities/youtube/youtube_entity.dart';
import 'package:spotify/domain/usecases/favourite/delete_play_list_usecase.dart';
import 'package:spotify/presentation/profile/bloc/favourite_cubit.dart';
import 'package:spotify/presentation/profile/bloc/favourite_state.dart';
import 'package:spotify/presentation/player/page/player.dart';
import 'package:spotify/presentation/profile/bloc/profile_info_cubit.dart';
import 'package:spotify/presentation/profile/bloc/profile_info_state.dart';
import 'package:spotify/service_locator.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(
        title: Text("Profile", style: TextStyle(fontWeight: FontWeight.bold)),
        bgColor: context.isDarkMode ? Color(0xff2C2B2B) : AppColors.grey,
        action: ThemeToggleButton(),
      ),
      body: Column(
        children: [
          _profileInfo(context),
          const SizedBox(height: 10),
          _favouriteList(context),
        ],
      ),
    );
  }

  Widget _profileInfo(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileInfoCubit()..getCurrentUser(),
      child: Container(
        height: MediaQuery.of(context).size.height / 4,
        width: double.infinity,
        decoration: BoxDecoration(
          color: context.isDarkMode ? Color(0xff2C2B2B) : AppColors.grey,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
        child: BlocBuilder<ProfileInfoCubit, ProfileInfoState>(
          builder: (context, state) {
            if (state is ProfileInfoLoading) {
              return Container(
                alignment: Alignment.center,
                child: CircularProgressIndicator(),
              );
            }
            if (state is ProfileInfoLoaded) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor:
                        context.isDarkMode
                            ? AppColors.grey
                            : AppColors.darkGrey,
                    child: Text(
                      getInitials(state.userAuthEntity.displayName),
                      style: TextStyle(
                        color: context.isDarkMode ? Colors.black : Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 35,
                      ),
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    state.userAuthEntity.email,
                    style: const TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    state.userAuthEntity.displayName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                ],
              );
            }
            if (state is ProfileInfoFailure) {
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
                      onPressed: () {},
                      // onPressed: () => updateFavourite(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }
            return Container();
          },
        ),
      ),
    );
  }

  Widget _favouriteList(BuildContext context) {
    updateFavourite() => {
      context.read<FavouriteCubit>().getFavouriteCollection(),
    };

    return BlocProvider(
      create: (_) => FavouriteCubit()..getFavouriteCollection(),
      child: BlocBuilder<FavouriteCubit, FavouriteState>(
        builder: (context, state) {
          if (state is FavouriteLoading) {
            return Container(
              alignment: Alignment.center,
              child: CircularProgressIndicator(),
            );
          }
          if (state is FavouriteLoaded) {
            if (state.songs.isEmpty) {
              return Column(
                children: [
                  Container(
                    height: 200,
                    alignment: Alignment.center,
                    child: const Text(
                      'No Favourites yet. Add from the playlist.',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    // onPressed: () => updateFavourite(),
                    onPressed: () {},
                    child: const Text('Refresh'),
                  ),
                ],
              );
            }
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  const Text(
                    "Favourite",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),

                  const SizedBox(height: 20),
                  _favouriteSongs(state.songs),
                ],
              ),
            );
          }
          if (state is FavouriteLoadFailure) {
            // Assuming your state has this
            return Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    'Failed to load: ${state.failure ?? "Unknown error"}. Try again?',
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

  Widget _favouriteSongs(List<FavouriteEntity> songs) {
    return ListView.separated(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: songs.length,
      separatorBuilder: (context, index) => const SizedBox(height: 20),
      itemBuilder:
          (context, index) => InkWell(
            onTap: () async {
              var favourites =
                  songs
                      .map(
                        (s) => YouTubeActivityEntity(
                          id: s.id,
                          title: s.title,
                          description: s.description,
                          publishedAt: s.publishedAt,
                          thumbnailUrl: s.thumbnailUrl,
                          channelTitle: "",
                          type: "",
                        ),
                      )
                      .toList();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) =>
                          Player(currentIndex: index, playlist: favourites),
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
                              .call<DeleteFavouriteUsecase>()
                              .call(
                                FavouriteParams(favouriteId: songs[index].id),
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
                                  message: "Favourite Removed Sucessfully",
                                  type: SnackBarType.success,
                                ),
                              );
                            },
                          );
                        },
                        icon: Icon(Icons.favorite, color: Colors.red),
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
