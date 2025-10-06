import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spotify/data/models/auth/user_auth_model.dart';

abstract class AuthLocalCacheService {
  Future<Either<String, bool>> cacheUser(UserAuthModel user);
  Future<Either<String, UserAuthModel>> getCachedUser();
  Future<Either<String, bool>> clearCachedUser();
}

class AuthLocalCacheServiceImpl extends AuthLocalCacheService {
  static const _cachedUserKey = "CACHED_SPOTIFY_USER";

  @override
  Future<Either<String, bool>> cacheUser(UserAuthModel user) async {
    print("meme1 cache user");
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_cachedUserKey, jsonEncode(user.toJson()));
      return const Right(true);
    } catch (e) {
      return Left("Failed to cache user: $e");
    }
  }

  @override
  Future<Either<String, UserAuthModel>> getCachedUser() async {
    print("meme1 gettcache");
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString(_cachedUserKey);

      if (userJson == null) return const Left("No cached user found");

      final user = UserAuthModel.fromJson(jsonDecode(userJson));
      return Right(user);
    } catch (e) {
      return Left("Failed to get cached user: $e");
    }
  }

  @override
  Future<Either<String, bool>> clearCachedUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_cachedUserKey);
      return const Right(true);
    } catch (e) {
      return Left("Failed to clear cached user: $e");
    }
  }
}
