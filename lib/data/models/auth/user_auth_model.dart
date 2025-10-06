import 'package:spotify/domain/entities/auth/user_auth_entity.dart';

class UserAuthModel extends UserAuthEntity {
  UserAuthModel({required super.uid, required super.email, required super.displayName});
 
  Map<String, dynamic> toJson() => {
    "uid": uid,
    "email": email,
    "displayName": displayName,
  };

  factory UserAuthModel.fromJson(Map<String, dynamic> json) {
    return UserAuthModel(
      uid: json["uid"],
      email: json["email"],
      displayName: json["displayName"],
    );
  }
}
