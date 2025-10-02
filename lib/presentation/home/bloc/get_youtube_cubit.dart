import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:spotify/data/models/youtube/youtube_param.dart';
import 'package:spotify/domain/usecases/youtube/youtube_usecase.dart';
import 'package:spotify/presentation/home/bloc/get_youtube_state.dart';
import 'package:spotify/service_locator.dart';

class GetYoutubeCubit extends Cubit<GetYoutubeState> {
  GetYoutubeCubit() : super(GetYoutubeLoading());

  Future<void> getNewVideos(String channelId, {int maxResults = 10}) async {
    final req = YouTubeVideoParam(
      channelId: channelId,
      // channelId: "UCp2dN-j_2QXEyp6FjvyvAqw",
      maxResults: 10,
    );
    var res = await getIt<GetYouTubeVideosUsecase>().call(req);
    res.fold(
      (l) => emit(GetYoutubeLoadFailure()),
      (r) => emit(GetYoutubeLoaded(songs: r)),
    );
  }
}
