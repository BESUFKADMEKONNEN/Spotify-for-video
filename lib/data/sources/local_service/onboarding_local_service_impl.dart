import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class OnboardingLocalService {
  Future<Either<String, void>> setOnboardingShown();
  Future<Either<String, bool>> isOnboardingShown();
}

class OnboardingLocalServiceImpl extends OnboardingLocalService {
  static const _keyOnboardingShown = "ONBOARDING_SHOWN";

  @override
  Future<Either<String, void>> setOnboardingShown() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_keyOnboardingShown, true);
      return const Right(null); //return Right
    } catch (e) {
      return Left(e.toString()); //wrap error
    }
  }

  @override
  Future<Either<String, bool>> isOnboardingShown() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final shown = prefs.getBool(_keyOnboardingShown) ?? false;
      return Right(shown);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
