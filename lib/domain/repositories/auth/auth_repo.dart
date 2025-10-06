import 'package:dartz/dartz.dart';
import 'package:spotify/data/models/auth/create_user_req.dart';
import 'package:spotify/data/models/auth/signin_user_req.dart';
import 'package:spotify/data/models/auth/user_auth_model.dart';

abstract class AuthRepository {
  Future<Either<String, UserAuthModel>> signup(CreateUserReq createUserReq);
  Future<Either<String, UserAuthModel>> signin(SigninUserReq signinUserReq);
}
