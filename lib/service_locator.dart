import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:spotify/data/repositories/local_service/auth_local_cache_repo_impl.dart';
import 'package:spotify/data/repositories/auth/auth_repo_impl.dart';
import 'package:spotify/data/repositories/favourite/favourite_repo_impl.dart';
import 'package:spotify/data/repositories/local_service/onboarding_repo_impl.dart';
import 'package:spotify/data/repositories/youtube/youtube_repo_impl.dart';
import 'package:spotify/data/sources/auth/auth_firebase_service.dart';
import 'package:spotify/data/sources/local_service/auth_local_cache_service_impl.dart';
import 'package:spotify/data/sources/favourite/favourite_firebase_service.dart';
import 'package:spotify/data/sources/local_service/onboarding_local_service_impl.dart';
import 'package:spotify/data/sources/youtube/youtube_service.dart';
import 'package:spotify/domain/repositories/local_service/auth_local_cache_repo.dart';
import 'package:spotify/domain/repositories/auth/auth_repo.dart';
import 'package:spotify/domain/repositories/favourite/favourite_repo.dart';
import 'package:spotify/domain/repositories/local_service/onboarding_repo.dart';
import 'package:spotify/domain/repositories/youtube/youtube_repo.dart';
import 'package:spotify/domain/usecases/local_service/cache_user_usecase.dart';
import 'package:spotify/domain/usecases/local_service/clear_cached_user_usecase.dart';
import 'package:spotify/domain/usecases/local_service/get_cached_user_usecase.dart';
import 'package:spotify/domain/usecases/auth/signin_usecase.dart';
import 'package:spotify/domain/usecases/auth/signup_usecase.dart';
import 'package:spotify/domain/usecases/favourite/add_play_list_usecase.dart';
import 'package:spotify/domain/usecases/favourite/delete_play_list_usecase.dart';
import 'package:spotify/domain/usecases/favourite/get_play_list_collection_usecase.dart';
import 'package:spotify/domain/usecases/favourite/get_play_list_usecase.dart';
import 'package:spotify/domain/usecases/local_service/onboarding_shown_usecase.dart';
import 'package:spotify/domain/usecases/youtube/youtube_usecase.dart';
import 'package:spotify/presentation/home/bloc/favourite_cubit.dart';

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
  getIt.registerSingleton<YouTubeVideoRepository>(YouTubeVideoRepositoryImpl());
  getIt.registerSingleton<GetYouTubeVideosUsecase>(
    GetYouTubeVideosUsecase(getIt<YouTubeVideoRepository>()),
  );

  //Favourite
  getIt.registerSingleton<FavouriteFirebaseService>(
    FavouriteFirebaseServiceImpl(),
  );
  getIt.registerSingleton<FavouriteRepo>(FavouriteRepoImpl());
  getIt.registerSingleton<AddFavouriteUsecase>(AddFavouriteUsecase());
  getIt.registerSingleton<DeleteFavouriteUsecase>(DeleteFavouriteUsecase());
  getIt.registerSingleton<GetFavouriteUsecase>(GetFavouriteUsecase());
  getIt.registerSingleton<GetFavouriteCollectionUsecase>(
    GetFavouriteCollectionUsecase(),
  );
  getIt.registerFactory<FavouriteCubit>(() => FavouriteCubit());

  //Local cached data
  getIt.registerSingleton<AuthLocalCacheService>(AuthLocalCacheServiceImpl());
  getIt.registerSingleton<AuthLocalCacheRepo>(AuthLocalCacheRepoImpl());
  getIt.registerSingleton<CacheUserUsecase>(CacheUserUsecase());
  getIt.registerSingleton<GetCachedUserUsecase>(GetCachedUserUsecase());
  getIt.registerSingleton<ClearCachedUserUsecase>(ClearCachedUserUsecase());

  // onboarding is shown
  getIt.registerSingleton<OnboardingLocalService>(OnboardingLocalServiceImpl());
  getIt.registerSingleton<OnboardingRepo>(OnboardingRepoImpl());
  getIt.registerSingleton<IsOnboardingShownUsecase>(IsOnboardingShownUsecase());
  getIt.registerSingleton<SetOnboardingShownUsecase>(
    SetOnboardingShownUsecase(),
  );
}
