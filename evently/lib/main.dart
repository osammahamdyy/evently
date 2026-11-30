

import 'package:evently/appthemes/theme.dart';
import 'package:evently/auth_UI/forgetPass.dart';
import 'package:evently/auth_UI/login.dart';
import 'package:evently/auth_UI/reg.dart';
import 'package:evently/firebase_options.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'onBoarding/onBoardingScreen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'theme_controller.dart';
import 'home/home_screen.dart';


Future<void> main() async {
  final binding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: binding);
  
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FlutterNativeSplash.remove();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, mode, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: mode,
        initialRoute: FirebaseAuth.instance.currentUser == null
    ? OnboardingScreen.routeName
    : HomeScreen.routeName,
        routes: {
          OnboardingScreen.routeName: (context) => const OnboardingScreen(),
          loginScreen.routeName: (context) => const loginScreen(),
          registerScreen.routeName: (context) => const registerScreen(),
          '/forgetpassword': (context) => const forgetpassword(),
          HomeScreen.routeName: (context) => const HomeScreen(),
        },
      ),
    );
  }
}
