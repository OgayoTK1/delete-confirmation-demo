import 'package:flutter/material.dart';
import 'package:alert_dialog/screens/home_screen.dart';

/// Entry point of the application.
///
/// Sets up a Material 3 themed app and delegates all UI to [HomeScreen],
/// where Divine's focus-session notes live under Samiratu's supervision.
void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Divine\'s Focus Board',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
        brightness: Brightness.light,
      ),
      home: const HomeScreen(),
    );
  }
}
