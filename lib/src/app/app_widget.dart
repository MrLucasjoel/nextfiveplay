import 'package:flutter/material.dart';
import 'package:nextfiveplay/src/view/home_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NextFivePlay',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 143, 141, 13)),
      ),
      home: const HomeView(title: 'Inicial'),
    );
  }
}