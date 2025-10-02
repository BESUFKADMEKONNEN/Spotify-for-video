import 'package:dartz/dartz.dart';
import 'package:spotify/core/configs/usecases/usecase.dart';
import 'package:spotify/data/models/auth/signin_user_req.dart';
import 'package:spotify/domain/repositories/auth/auth_repo.dart';
import 'package:spotify/service_locator.dart';

class SigninUsecase implements Usecase<Either, SigninUserReq> {
  @override
  Future<Either> call(SigninUserReq params) async {
    return getIt<AuthRepository>().signin(params);
  }
}
