import 'package:flutter/material.dart';
import "./screens/navigation.dart";

void main() {
  runApp(const MusicApp());
}

class MusicApp extends StatefulWidget {
  const MusicApp({super.key});

  // A static helper to find the state from descendants
  static _MusicAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_MusicAppState>()!;

  @override
  State<MusicApp> createState() => _MusicAppState();
}

class _MusicAppState extends State<MusicApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Music Pro',
      theme: ThemeData(brightness: Brightness.light, primarySwatch: Colors.blue),
      darkTheme: ThemeData(brightness: Brightness.dark, primarySwatch: Colors.blue),
      themeMode: _themeMode,
      onGenerateRoute: AppNavigator.generateRoute,
      initialRoute: AppNavigator.home,
    );
  }
}