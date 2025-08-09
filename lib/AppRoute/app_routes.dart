import 'package:flutter_application_0/UI/Screens/Home/home_screen.dart';
import 'package:flutter_application_0/UI/Screens/Home/search_screen.dart';
import 'package:flutter_application_0/UI/Screens/splash_screen.dart';

import '../UI/Screens/Auth/login_screen.dart';
import '../UI/Screens/Auth/signup_screen.dart';


  class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String search = '/search';

  static final routes = {
    splash: (context) => const SplashScreen(),
    login: (context) => const LoginScreen(),
    signup: (context) => const SignUpScreen(),
    home: (context) => const HomeScreen(),
    search: (context) => const SearchScreen(),
  };
}