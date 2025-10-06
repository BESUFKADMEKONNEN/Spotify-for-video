import 'package:dartz/dartz.dart';

abstract class OnboardingRepo {
  Future<Either<String, bool>> isOnboardingShown();
  Future<Either<String, void>> setOnboardingShown();
}
