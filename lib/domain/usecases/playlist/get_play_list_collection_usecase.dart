import 'package:dartz/dartz.dart';
import 'package:spotify/core/configs/usecases/usecase.dart';
import 'package:spotify/domain/entities/playlist/Play_list_entity.dart';
import 'package:spotify/domain/repositories/playlist/play_list_repo.dart';
import 'package:spotify/service_locator.dart';

class NoParams {}

class GetPlayListCollectionUsecase
    implements Usecase<Either<String, List<PlayListEntity>>, NoParams> {
  @override
 Future<Either<String, List<PlayListEntity>>> call(NoParams params) {
    print("usecase1 called ✅");
    return getIt<PlayListRepo>().getPlayListColllection();
  }
}

// class GetPlayListCollectionUsecase
//     implements Usecase<Either<String, List<PlayListEntity>>, NoParams> {
//   @override
//   Future<Either<String, List<PlayListEntity>>> call(NoParams params) {
//     print("usecase1 called ✅");
//     return getIt<PlayListRepo>().getPlayListColllection();
//   }
// }
