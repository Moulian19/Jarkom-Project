import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const RonaKueApp());
}

class RonaKueApp extends StatelessWidget {
  const RonaKueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rona Kue',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFAF7F0),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}