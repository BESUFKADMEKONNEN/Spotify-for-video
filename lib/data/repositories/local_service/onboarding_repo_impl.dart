import 'package:dartz/dartz.dart';
import 'package:spotify/data/sources/local_service/onboarding_local_service_impl.dart';
import 'package:spotify/domain/repositories/local_service/onboarding_repo.dart';
import 'package:spotify/service_locator.dart';

class OnboardingRepoImpl extends OnboardingRepo {
  @override
  Future<Either<String, bool>> isOnboardingShown() async {
    return await getIt<OnboardingLocalService>().isOnboardingShown();
  }

  @override
  Future<Either<String, void>> setOnboardingShown() async {
    return await getIt<OnboardingLocalService>().setOnboardingShown();
  }
}
