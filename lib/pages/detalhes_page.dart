import 'package:flutter/material.dart';
import '../models/prova.dart';

class DetalhesPage extends StatelessWidget {
  final Prova prova;
  const DetalhesPage({super.key, required this.prova});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text(prova.disciplina)));
  }
}