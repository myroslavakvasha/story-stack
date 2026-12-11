import 'package:flutter/material.dart';
import 'package:story_stack/presentation/home/screen/home_screen.dart';

import '../launch/screen/launch_screen.dart';

class AppRouter{
  const AppRouter._();

  static const String launchScreen = '/';
  static const String homeScreen = '/home';

  static Route<dynamic> generateRoute(RouteSettings settings){
    switch(settings.name){
      case launchScreen:
        return MaterialPageRoute(builder: (_) => const LaunchScreen());
      case homeScreen:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      default:
        throw Exception('Route not found: ${settings.name}');
    }
  }
}
