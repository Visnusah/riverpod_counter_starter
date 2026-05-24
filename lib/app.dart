import 'package:flutter/material.dart';
import 'package:riverpod_test/screens/coutner_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Riverpod State Management',
      home: const CounterScreen(),
    );
  }
}
