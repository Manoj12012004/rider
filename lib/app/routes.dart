import 'package:flutter/material.dart';

import '../presentation/screens/auth/login_screen.dart';
import '../presentation/screens/auth/otp_screeen.dart';
import '../presentation/screens/auth/profile_setup.dart';
import '../presentation/screens/home/home_screen.dart';

class AppRoutes {
  static const login = '/login';
  static const otp = '/otp';
  static const profileSetup = '/profile_setup';
  static const home = '/home';
  static const selectDestination = '/select_destination';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case otp:
        final phone = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => const OtpScreen(),
          settings: RouteSettings(arguments: phone),
        );
      case profileSetup:
        return MaterialPageRoute(builder: (_) => const ProfileSetupScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      // case selectDestination:
      //   return MaterialPageRoute(
      //     builder: (_) => const SelectDestinationScreen(),
      //   );
      default:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
    }
  }
}
