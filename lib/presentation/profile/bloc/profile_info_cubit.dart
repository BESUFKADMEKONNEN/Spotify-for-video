import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/common/helpers/no_params.dart';
import 'package:spotify/domain/entities/auth/user_auth_entity.dart';
import 'package:spotify/domain/usecases/local_service/get_cached_user_usecase.dart';
import 'package:spotify/presentation/profile/bloc/profile_info_state.dart';
import 'package:spotify/service_locator.dart';

class ProfileInfoCubit extends Cubit<ProfileInfoState> {
  ProfileInfoCubit() : super(ProfileInfoLoading());

  Future<Either<String, UserAuthEntity>> getCurrentUser() async {
    var res = await getIt<GetCachedUserUsecase>().call(NoParams());
    res.fold(
      (l) {
        emit(ProfileInfoFailure(error: l));
      },
      (user) {
        emit(ProfileInfoLoaded(userAuthEntity: user));
      },
    );
    return res;
  }
}
