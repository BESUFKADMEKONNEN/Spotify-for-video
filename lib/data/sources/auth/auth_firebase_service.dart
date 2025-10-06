import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:spotify/data/models/auth/create_user_req.dart';
import 'package:spotify/data/models/auth/signin_user_req.dart';

abstract class AuthFirebaseService {
  Future<Either> signin(SigninUserReq signinUserReq);
  Future<Either> signup(CreateUserReq createUserReq);
  Future<Either> getUser();
}

class AuthFirebaseServiceImpl extends AuthFirebaseService {
  @override
  Future<Either> signin(SigninUserReq signinUserReq) async {
    try {
      final userCred = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: signinUserReq.email,
        password: signinUserReq.password,
      );
      final uid = userCred.user?.uid;
      if (uid == null) return Left("Signin failed: User ID not found");

      return Right(uid);
    } on FirebaseException catch (e) {
      String message = "";
      if (e.code == "invalid-email") {
        message = "The email address is invalid.";
      } else if (e.code == "user-not-found") {
        message = "No user found with this email.";
      } else if (e.code == "wrong-password") {
        message = "Incorrect password. Please try again.";
      } else if (e.code == "user-disabled") {
        message = "This account has been disabled.";
      } else if (e.code == "invalid-credential") {
        message = "Invalid credentials provided, please check.";
      } else if (e.message != null) {
        message = e.message!;
      } else {
        message = "An unknown error occurred. Please try again.";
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
        message = "The password provided is too weak.";
      } else if (e.code == "email-already-in-use") {
        message = "The email is already used, try another one.";
      } else if (e.message != null) {
        message = e.message!;
      } else {
        message = "An unknown error occurred.";
      }
      return Left(message);
    }
  }

  @override
  Future<Either> getUser() async {
    try {
      return Right("Signup was Successfull");
    } on FirebaseException catch (e) {
      return Left(e);
    }
  }
}
