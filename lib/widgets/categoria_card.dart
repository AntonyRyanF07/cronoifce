import 'package:flutter/material.dart';

// Componente de cartão de cada tipo de avaliação.
class CategoriaCard extends StatelessWidget {
  final IconData icone;
  final String nome;
  final int quantidade;
  final bool selecionado;
  final VoidCallback onTap;

  const CategoriaCard({
    super.key,
    required this.icone,
    required this.nome,
    required this.quantidade,
    required this.selecionado,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final corFundo = selecionado ? Colors.indigo.shade400 : Colors.indigo.shade100;
    final corConteudo = selecionado ? Colors.white : Colors.indigo.shade900;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 86,
        decoration: BoxDecoration(
          color: corFundo,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icone, color: corConteudo),
            Text(nome, style: TextStyle(color: corConteudo)),
            Text('$quantidade', style: TextStyle(color: corConteudo, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}