import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:spotify/common/helpers/no_params.dart';
import 'package:spotify/core/configs/assets/app_vectors.dart';
import 'package:spotify/domain/usecases/local_service/get_cached_user_usecase.dart';
import 'package:spotify/domain/usecases/local_service/onboarding_shown_usecase.dart';
import 'package:spotify/presentation/auth/page/signin_or_signup.dart';
import 'package:spotify/presentation/home/page/home.dart';
import 'package:spotify/presentation/intro/get_started.dart';
import 'package:spotify/service_locator.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    _redirect();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: SvgPicture.asset(AppVectors.logo)));
  }

  Future<void> _redirect() async {
    await Future.delayed(const Duration(seconds: 2));

    //check if onboarding shown
    final onboardingResult = await getIt<IsOnboardingShownUsecase>().call(
      NoParams(),
    );

    bool onboardingShown = false;
    onboardingResult.fold(
      (l) => onboardingShown = false, // onboarding not shown before
      (r) => onboardingShown = r, // onboarding shown before
    );

    //check user is cached
    final cachedUserResult = await getIt<GetCachedUserUsecase>().call(
      NoParams(),
    );

    bool isSignedIn = false;
    cachedUserResult.fold(
      (l) => isSignedIn = false,
      (user) => isSignedIn = user != null, // user is your UserAuthEntity
    );

    if (!mounted) return;

    if (!onboardingShown) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const GetStarted()),
      );
    } else if (!isSignedIn) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const SigninOrSignup()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    }
  }
}
