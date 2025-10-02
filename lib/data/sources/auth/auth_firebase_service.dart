import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:spotify/data/models/auth/create_user_req.dart';
import 'package:spotify/data/models/auth/signin_user_req.dart';

abstract class AuthFirebaseService {
  Future<Either> signin(SigninUserReq signinUserReq);
  Future<Either> signup(CreateUserReq createUserReq);
}

class AuthFirebaseServiceImpl extends AuthFirebaseService {
  @override
  Future<Either> signin(SigninUserReq signinUserReq) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: signinUserReq.email,
        password: signinUserReq.password,
      );
      return Right("Signin was Successfull");
    } on FirebaseException catch (e) {
      String message = "";
      if (e.code == "invalid-email") {
        message = "No user found with this email.";
      } else if (e.code == "invalid-credential") {
        message = "Invalid credentials provided, Please use the correct one.";
      }
      return Left(message);
    }
  }

  @override
  Future<Either> signup(CreateUserReq createUserReq) async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: createUserReq.email,
        password: createUserReq.password,
      );

      return Right("Signup was Successfull");
    } on FirebaseException catch (e) {
      String message = "";
      if (e.code == "weak-password") {
        message = "The password is provided is too weak.";
      } else if (e.code == "email-already-in-use") {
        message = "The email is already used, Try other email.";
      }
      return Left(message);
    }
  }
}
