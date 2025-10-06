import 'package:dartz/dartz.dart';
import 'package:spotify/core/configs/usecases/usecase.dart';
import 'package:spotify/data/models/auth/create_user_req.dart';
import 'package:spotify/data/models/auth/user_auth_model.dart';
import 'package:spotify/domain/repositories/auth/auth_repo.dart';
import 'package:spotify/service_locator.dart';

class SignupUsecase
    implements Usecase<Either<String, UserAuthModel>, CreateUserReq> {
  @override
  Future<Either<String, UserAuthModel>> call(CreateUserReq params) async {
    return getIt<AuthRepository>().signup(params);
  }
}
