import 'package:flutter/material.dart';
import 'screens/map_screen.dart';

void main() {
  runApp(const KnightsPathApp());
}

class KnightsPathApp extends StatelessWidget {
  const KnightsPathApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Knight's Path",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const MapScreen(),
    );
  }
}