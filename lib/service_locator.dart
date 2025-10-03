import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:spotify/data/repositories/auth/auth_repo_impl.dart';
import 'package:spotify/data/repositories/playlist/play_list_repo_impl.dart';
import 'package:spotify/data/repositories/youtube/youtube_repo_impl.dart';
import 'package:spotify/data/sources/auth/auth_firebase_service.dart';
import 'package:spotify/data/sources/playlist/play_list_firebase_service.dart';
import 'package:spotify/data/sources/youtube/youtube_service.dart';
import 'package:spotify/domain/repositories/auth/auth_repo.dart';
import 'package:spotify/domain/repositories/playlist/play_list_repo.dart';
import 'package:spotify/domain/repositories/youtube/youtube_repo.dart';
import 'package:spotify/domain/usecases/auth/signin_usecase.dart';
import 'package:spotify/domain/usecases/auth/signup_usecase.dart';
import 'package:spotify/domain/usecases/playlist/add_play_list_usecase.dart';
import 'package:spotify/domain/usecases/playlist/delete_play_list_usecase.dart';
import 'package:spotify/domain/usecases/playlist/get_play_list_collection_usecase.dart';
import 'package:spotify/domain/usecases/playlist/get_play_list_usecase.dart';
import 'package:spotify/domain/usecases/youtube/youtube_usecase.dart';
import 'package:spotify/presentation/home/bloc/play_list_cubit.dart';

final getIt = GetIt.instance;

Future<void> initializeDependencies() async {
  // Auth
  getIt.registerSingleton<AuthFirebaseService>(AuthFirebaseServiceImpl());
  getIt.registerSingleton<AuthRepository>(AuthRepositoryImpl());
  getIt.registerSingleton<SignupUsecase>(SignupUsecase());
  getIt.registerSingleton<SigninUsecase>(SigninUsecase());

  // Youtube
  String key = dotenv.get("YOUTUBE_API_KEY");
  getIt.registerSingleton<YouTubeVideoService>(
    YouTubeVideoServiceImpl(apiKey: key),
  );
  // getIt.registerSingleton<YouTubeVideoRepository>(
  //   YouTubeVideoRepositoryImpl(service: getIt<YouTubeVideoService>()),
  // );

  getIt.registerSingleton<YouTubeVideoRepository>(YouTubeVideoRepositoryImpl());
  getIt.registerSingleton<GetYouTubeVideosUsecase>(
    GetYouTubeVideosUsecase(getIt<YouTubeVideoRepository>()),
  );

  //Play List
  getIt.registerSingleton<PlayListFirebaseService>(
    PlayListFirebaseServiceImpl(),
  );
  getIt.registerSingleton<PlayListRepo>(PlayListRepoImpl());
  getIt.registerSingleton<AddPlayListUsecase>(AddPlayListUsecase());
  getIt.registerSingleton<DeletePlayListUsecase>(DeletePlayListUsecase());
  getIt.registerSingleton<GetPlayListUsecase>(GetPlayListUsecase());
  getIt.registerSingleton<GetPlayListCollectionUsecase>(
    GetPlayListCollectionUsecase(),
  );
  // Cubits / Blocs
  getIt.registerFactory<PlayListCubit>(() => PlayListCubit());
}
