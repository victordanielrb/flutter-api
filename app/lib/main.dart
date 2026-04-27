import 'package:flutter/material.dart';
import 'screens/carro_list_screen.dart';

void main() {
  runApp(const CarrosApp());
}

class CarrosApp extends StatelessWidget {
  const CarrosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Carros CRUD',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const CarroListScreen(),
    );
  }
}