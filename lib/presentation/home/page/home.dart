import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:spotify/common/helpers/is_dark_mode.dart';
import 'package:spotify/common/widgets/appbar/basic_appbar.dart';
import 'package:spotify/core/configs/assets/app_images.dart';
import 'package:spotify/core/configs/assets/app_vectors.dart';
import 'package:spotify/core/configs/theme/app_colors.dart';
import 'package:spotify/presentation/home/bloc/favourite_cubit.dart';
import 'package:spotify/presentation/home/widget/new_videos.dart';
import 'package:spotify/presentation/home/widget/play_list.dart';
import 'package:spotify/presentation/profile/page/profile_page.dart';

//
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

// ... imports unchanged

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState(); // Move super first
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FavouriteCubit()..getFavouriteCollection(),
      child: Scaffold(
        appBar: BasicAppbar(
          action: IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfilePage()),
              );
            },
            icon: Icon(Icons.person),
          ),
          hideBack: true,
          title: SvgPicture.asset(AppVectors.logo, height: 40, width: 40),
        ),
        body: NestedScrollView(
          headerSliverBuilder:
              (context, innerBoxIsScrolled) => [
                SliverToBoxAdapter(child: _homeTopCard()),
                SliverToBoxAdapter(child: _tabs()),
              ],
          body: TabBarView(
            controller: _tabController,
            children: [
              _buildTabContent(
                channelId: "UCCj956IF62FbT7Gouszaj9w",
                filterKey: "news",
              ),
              _buildTabContent(
                channelId: "UCRMqQWxCWE0VMvtUElm-rEA",
                filterType: "audio",
              ),
              _buildTabContent(
                channelId: "UCStaiwu-FAgp_RC_tBiLh9A",
                filterKey: "music",
              ),
              _buildTabContent(
                channelId: "UCRpRaRS1Gb8w-NVodMVsWSQ",
                filterKey: "podcast",
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Extracted for DRY (less repetition)
  Widget _buildTabContent({
    required String channelId,
    String? filterKey,
    String? filterType,
  }) {
    return SingleChildScrollView(
      child: Column(
        children: [
          NewVideos(
            channelId: channelId,
            filterKey: filterKey,
            filterType: filterType,
          ),
          const SizedBox(height: 20),
          PlayList(
            channelId: channelId,
            filterKey: filterKey,
            filterType: filterType,
          ),
        ],
      ),
    );
  }

  Widget _homeTopCard() {
    return Center(
      child: SizedBox(
        height: 140,
        child: Stack(
          children: [
            Align(
              alignment: Alignment.bottomCenter,
              child: SvgPicture.asset(AppVectors.homeTopCard),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 60),
                child: Image.asset(AppImages.homeArtist),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabs() {
    return TabBar(
      controller: _tabController,
      labelColor: context.isDarkMode ? Colors.white : Colors.black,
      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
      indicatorColor: AppColors.primary,
      tabs: [
        Text(
          "News",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        Text(
          "Musics",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        Text(
          "Videos",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        Text(
          "Podcast",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}

// class _HomePageState extends State<HomePage>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;

//   @override
//   void initState() {
//     _tabController = TabController(length: 4, vsync: this);
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (_) => PlayListCubit()..getPlayListCollection(),
//       child: Scaffold(
//         appBar: BasicAppbar(
//           hideBack: true,
//           title: SvgPicture.asset(AppVectors.logo, height: 40, width: 40),
//         ),
//         body: NestedScrollView(
//           headerSliverBuilder:
//               (context, innerBoxIsScrolled) => [
//                 SliverToBoxAdapter(child: _homeTopCard()),
//                 SliverToBoxAdapter(child: _tabs()),
//               ],
//           body: TabBarView(
//             controller: _tabController,
//             children: [
//               SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     NewVideos(
//                       channelId: "UCCj956IF62FbT7Gouszaj9w",
//                       filterKey: "news",
//                     ),
//                     SizedBox(height: 20),
//                     PlayList(),
//                   ],
//                 ),
//               ),
//               SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     NewVideos(
//                       channelId: "UCRMqQWxCWE0VMvtUElm-rEA",
//                       filterType: "audio",
//                     ),
//                     SizedBox(height: 20),
//                     PlayList(),
//                   ],
//                 ),
//               ),
//               SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     NewVideos(
//                       channelId: "UCStaiwu-FAgp_RC_tBiLh9A",
//                       filterKey: "music",
//                     ),
//                     SizedBox(height: 20),
//                     PlayList(),
//                   ],
//                 ),
//               ),
//               SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     NewVideos(
//                       channelId: "UCRpRaRS1Gb8w-NVodMVsWSQ",
//                       filterKey: "podcast",
//                     ),
//                     SizedBox(height: 20),
//                     PlayList(),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _homeTopCard() {
//     return Center(
//       child: SizedBox(
//         height: 140,
//         child: Stack(
//           children: [
//             Align(
//               alignment: Alignment.bottomCenter,
//               child: SvgPicture.asset(AppVectors.homeTopCard),
//             ),
//             Align(
//               alignment: Alignment.bottomRight,
//               child: Padding(
//                 padding: const EdgeInsets.only(right: 60),
//                 child: Image.asset(AppImages.homeArtist),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _tabs() {
//     return TabBar(
//       controller: _tabController,
//       labelColor: context.isDarkMode ? Colors.white : Colors.black,
//       padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
//       indicatorColor: AppColors.primary,
//       tabs: [
//         Text(
//           "News",
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//         ),
//         Text(
//           "Musics",
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//         ),
//         Text(
//           "Videos",
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//         ),
//         Text(
//           "Podcast",
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//         ),
//       ],
//     );
//   }
// }

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;

//   @override
//   void initState() {
//     _tabController = TabController(length: 4, vsync: this);
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (_) => PlayListCubit()..getPlayListCollection(),
//       child: Scaffold(
//         appBar: BasicAppbar(
//           hideBack: true,
//           title: SvgPicture.asset(AppVectors.logo, height: 40, width: 40),
//         ),
//         body: SingleChildScrollView(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               _homeTopCard(),
//               _tabs(),
//               SizedBox(
//                 height: 260,
//                 child: TabBarView(
//                   controller: _tabController,
//                   children: [
//                     // bbc
//                     NewVideos(
//                       channelId: "UCCj956IF62FbT7Gouszaj9w",
//                       filterKey: "news",
//                     ),
//                     // spotify
//                     NewVideos(
//                       channelId: "UCRMqQWxCWE0VMvtUElm-rEA",
//                       filterType: "audio",
//                     ),
//                     // youtube music
//                     NewVideos(
//                       channelId: "UCStaiwu-FAgp_RC_tBiLh9A",
//                       filterKey: "music",
//                     ),
//                     //The Moth poscast
//                     NewVideos(
//                       channelId: "UCRpRaRS1Gb8w-NVodMVsWSQ",
//                       filterKey: "podcast",
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 40),
//               PlayList(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _homeTopCard() {
//     return Center(
//       child: SizedBox(
//         height: 140,
//         child: Stack(
//           children: [
//             Align(
//               alignment: Alignment.bottomCenter,
//               child: SvgPicture.asset(AppVectors.homeTopCard),
//             ),
//             Align(
//               alignment: Alignment.bottomRight,
//               child: Padding(
//                 padding: const EdgeInsets.only(right: 60),
//                 child: Image.asset(AppImages.homeArtist),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _tabs() {
//     return TabBar(
//       controller: _tabController,
//       labelColor: context.isDarkMode ? Colors.white : Colors.black,
//       padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
//       indicatorColor: AppColors.primary,
//       tabs: [
//         Text(
//           "News",
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//         ),
//         Text(
//           "Musics",
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//         ),
//         Text(
//           "Videos",
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//         ),
//         Text(
//           "Podcast",
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//         ),
//       ],
//     );
//   }
// }
