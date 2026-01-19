import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'player_screen.dart';
import 'metadata_screen.dart';

class AppNavigator {
  static const String home = '/';
  static const String player = '/player';
  static const String metadata = '/metadata';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case player:
        return MaterialPageRoute(builder: (_) => const PlayerScreen());
      case metadata:
        return MaterialPageRoute(builder: (_) => const MetadataScreen());
      default:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
    }
  }
}