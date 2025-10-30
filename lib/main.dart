import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:se7ty/core/routes/routes.dart';
import 'package:se7ty/core/services/local/local_helper.dart';
import 'package:se7ty/core/utils/theme.dart';
import 'firebase_options.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await LocalHelper.init();
  GoogleSignIn.instance.initialize(
    serverClientId:
        "1078435462997-jopjl4t57gl11dvj1qfrb6v8g49qvifp.apps.googleusercontent.com",
  );
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      locale: Locale('ar'),
      supportedLocales: [Locale('ar')],
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      routerConfig: Routes.routes,
      theme: AppTheme.lightTheme,
    );
  }
}
