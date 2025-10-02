import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:spotify/data/repositories/auth/auth_repo_impl.dart';
import 'package:spotify/data/repositories/youtube/youtube_repo_impl.dart';
import 'package:spotify/data/sources/auth/auth_firebase_service.dart';
import 'package:spotify/data/sources/youtube/youtube_service.dart';
import 'package:spotify/domain/repositories/auth/auth_repo.dart';
import 'package:spotify/domain/repositories/youtube/youtube_repo.dart';
import 'package:spotify/domain/usecases/auth/signin_usecase.dart';
import 'package:spotify/domain/usecases/auth/signup_usecase.dart';
import 'package:spotify/domain/usecases/youtube/youtube_usecase.dart';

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
  getIt.registerSingleton<YouTubeVideoRepository>(
    YouTubeVideoRepositoryImpl(service: getIt<YouTubeVideoService>()),
  );
  getIt.registerSingleton<GetYouTubeVideosUsecase>(
    GetYouTubeVideosUsecase(getIt<YouTubeVideoRepository>()),
  );
}
