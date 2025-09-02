import 'package:flutter/material.dart';
import 'conversor_de_moeda.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: const ConversorDeMoeda(title: 'Flutter Demo Home Page'),
    );
  }
}
