import 'package:flutter/material.dart';

// Cartão superior que exibe os contadores gerais das avaliações.
class ResumoCard extends StatelessWidget {
  final int total;
  final int pendentes;
  final int concluidas;

  const ResumoCard({
    super.key,
    required this.total,
    required this.pendentes,
    required this.concluidas,
  });

  // Monta o cartão horizontal dividido em três colunas de indicadores.
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.fromLTRB(14, 14, 14, 10),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            _contador('Total', total, Colors.black87),
            _contador('Pendentes', pendentes, Colors.orange.shade900),
            _contador('Concluídas', concluidas, Colors.indigo.shade800),
          ],
        ),
      ),
    );
  }

  // Constrói uma coluna individual com o número em destaque e seu rótulo.
  Widget _contador(String rotulo, int valor, Color cor) {
    return Expanded(
      child: Column(
        children: [
          Text(
            '$valor',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: cor,
            ),
          ),
          Text(rotulo, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}