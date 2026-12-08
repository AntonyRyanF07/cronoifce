import 'package:flutter/material.dart';

import 'pages/home_page.dart';

void main() {
  runApp(const CronoIfceApp());
}

class CronoIfceApp extends StatelessWidget {
  const CronoIfceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CronoIFCE - Calendário de Provas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const HomePage(),
    );
  }
}