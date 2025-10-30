import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/routes/routes.dart';
import 'package:se7ty/core/services/local/local_helper.dart';
import 'package:se7ty/core/utils/assets.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 1), () {
      bool isOnboarding = LocalHelper.getIsOnBoardingShown() ?? false;

      if (isOnboarding) {
        User? user = FirebaseAuth.instance.currentUser;
        if (user != null) {
          pushWithReplacment(context: context, route: Routes.Main_patient);
        } else {
          pushWithReplacment(context: context, route: Routes.welcom);
        }
      } else {
        pushWithReplacment(context: context, route: Routes.onBoarding);
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Image.asset(AppAssets.logo, width: 300, height: 300)],
        ),
      ),
    );
  }
}
