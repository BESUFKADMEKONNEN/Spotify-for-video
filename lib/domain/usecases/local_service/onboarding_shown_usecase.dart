import 'package:dartz/dartz.dart';
import 'package:spotify/common/helpers/no_params.dart';
import 'package:spotify/core/configs/usecases/usecase.dart';
import 'package:spotify/domain/repositories/local_service/onboarding_repo.dart';
import 'package:spotify/service_locator.dart';

class IsOnboardingShownUsecase
    implements Usecase<Either<String, bool>, NoParams> {
  @override
  Future<Either<String, bool>> call(NoParams params) async {
    return await getIt<OnboardingRepo>().isOnboardingShown();
  }
}

class SetOnboardingShownUsecase
    implements Usecase<Either<String, void>, NoParams> {
  @override
  Future<Either<String, void>> call(NoParams params) async {
    return await getIt<OnboardingRepo>().setOnboardingShown();
  }
}
