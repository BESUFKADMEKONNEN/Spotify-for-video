import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:spotify/data/models/auth/create_user_req.dart';
import 'package:spotify/data/models/auth/signin_user_req.dart';
import 'package:spotify/data/models/auth/user_auth_model.dart';

abstract class AuthFirebaseService {
  Future<Either<String, UserAuthModel>> signin(SigninUserReq signinUserReq);
  Future<Either<String, UserAuthModel>> signup(CreateUserReq createUserReq);
}

class AuthFirebaseServiceImpl extends AuthFirebaseService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref().child(
    "users",
  );

  @override
  Future<Either<String, UserAuthModel>> signin(
    SigninUserReq signinUserReq,
  ) async {
    try {
      final userCred = await _firebaseAuth.signInWithEmailAndPassword(
        email: signinUserReq.email,
        password: signinUserReq.password,
      );

      final uid = userCred.user!.uid;

      final snapshot = await _dbRef.child(uid).get();
      if (!snapshot.exists) return Left("User profile not found");

      final data = Map<String, dynamic>.from(snapshot.value as Map);
      final userModel = UserAuthModel.fromJson(data);

      return Right(userModel);
    } on FirebaseAuthException catch (e) {
      return Left(_mapFirebaseAuthError(e));
    }
  }

  @override
  Future<Either<String, UserAuthModel>> signup(
    CreateUserReq createUserReq,
  ) async {
    try {
      final userCred = await _firebaseAuth.createUserWithEmailAndPassword(
        email: createUserReq.email,
        password: createUserReq.password,
      );

      final uid = userCred.user!.uid;

      final userModel = UserAuthModel(
        uid: uid,
        email: createUserReq.email,
        displayName: createUserReq.fullName,
      );

      await _dbRef.child(uid).set(userModel.toJson());

      return Right(userModel);
    } on FirebaseAuthException catch (e) {
      return Left(_mapFirebaseAuthError(e));
    }
  }

  String _mapFirebaseAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case "invalid-email":
        return "The email address is invalid.";
      case "user-not-found":
        return "No user found with this email.";
      case "wrong-password":
        return "Incorrect password. Please try again.";
      case "user-disabled":
        return "This account has been disabled.";
      case "invalid-credential":
        return "Invalid credentials provided, please check.";
      case "weak-password":
        return "The password provided is too weak.";
      case "email-already-in-use":
        return "The email is already used, try another one.";
      default:
        return e.message ?? "An unknown error occurred.";
    }
  }
}

// class AuthFirebaseServiceImpl extends AuthFirebaseService {
//   @override
//   Future<Either> signin(SigninUserReq signinUserReq) async {
//     try {
//       await FirebaseAuth.instance.signInWithEmailAndPassword(
//         email: signinUserReq.email,
//         password: signinUserReq.password,
//       );
//       return Right("Signin was Successfull");
//     } on FirebaseException catch (e) {
//       String message = "";
//       if (e.code == "invalid-email") {
//         message = "The email address is invalid.";
//       } else if (e.code == "user-not-found") {
//         message = "No user found with this email.";
//       } else if (e.code == "wrong-password") {
//         message = "Incorrect password. Please try again.";
//       } else if (e.code == "user-disabled") {
//         message = "This account has been disabled.";
//       } else if (e.code == "invalid-credential") {
//         message = "Invalid credentials provided, please check.";
//       } else if (e.message != null) {
//         message = e.message!;
//       } else {
//         message = "An unknown error occurred. Please try again.";
//       }
//       return Left(message);
//     }
//   }
//   @override
//   Future<Either> signup(CreateUserReq createUserReq) async {
//     try {
//       await FirebaseAuth.instance.createUserWithEmailAndPassword(
//         email: createUserReq.email,
//         password: createUserReq.password,
//       );
//       return Right("Signup was Successfull");
//     } on FirebaseException catch (e) {
//       String message = "";
//       if (e.code == "weak-password") {
//         message = "The password provided is too weak.";
//       } else if (e.code == "email-already-in-use") {
//         message = "The email is already used, try another one.";
//       } else if (e.message != null) {
//         message = e.message!;
//       } else {
//         message = "An unknown error occurred.";
//       }
//       return Left(message);
//     }
//   }
//   @override
//   Future<Either<String, UserAuthModel>> getSignedInUser() {
//     // TODO: implement getSignedInUser
//     throw UnimplementedError();
//   }
//   @override
//   Future<void> signout() {
//     // TODO: implement signout
//     throw UnimplementedError();
//   }
// }
