import 'package:flutter/material.dart';

import '../models/prova.dart';
import '../widgets/filtro_bar.dart';
import '../widgets/item_card.dart';
import '../widgets/resumo_card.dart';
import '../widgets/categoria_card.dart';
import 'cadastro_page.dart';
import 'detalhes_page.dart';
import 'feriados_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Lista inicial de avaliações cadastradas no calendário do curso.
  List<Prova> provas = [
    Prova('Dispositivos Móveis', '10/12/2026', TipoAvaliacao.projeto, 4.0),
    Prova('Testes de Software', '12/12/2026', TipoAvaliacao.prova, 3.5),
    Prova('Engenharia de Software II', '05/12/2026', TipoAvaliacao.seminario, 2.5, concluida: true),
    Prova('Banco de Dados II', '15/12/2026', TipoAvaliacao.trabalho, 3.0),
    Prova('Redes de Computadores', '02/12/2026', TipoAvaliacao.prova, 3.0, concluida: true),
  ];

  String filtro = 'Todas';
  TipoAvaliacao? tipoEscolhido;

  // Getters que calculam os contadores exibidos no ResumoCard.
  int get total => provas.length;
  int get pendentes => provas.where((p) => !p.concluida).length;
  int get concluidas => provas.where((p) => p.concluida).length;

  // Retorna o ícone correspondente a cada tipo de avaliação.
  IconData iconeDoTipo(TipoAvaliacao tipo) {
    switch (tipo) {
      case TipoAvaliacao.prova:
        return Icons.edit_document;
      case TipoAvaliacao.trabalho:
        return Icons.assignment;
      case TipoAvaliacao.seminario:
        return Icons.co_present;
      case TipoAvaliacao.projeto:
        return Icons.code;
    }
  }

  // Abre a tela de cadastro e adiciona a nova prova retornada na lista.
  Future<void> abrirCadastro() async {
    final novaProva = await Navigator.push<Prova>(
      context,
      MaterialPageRoute(builder: (_) => const CadastroPage()),
    );

    if (novaProva != null) {
      setState(() {
        provas.add(novaProva);
      });
    }
  }

  // Abre a tela de detalhes da prova e atualiza a lista caso o status mude.
  Future<void> abrirDetalhes(Prova prova) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetalhesPage(prova: prova)),
    );
    setState(() {});
  }

  // Filtra a lista combinando o status selecionado e o tipo escolhido na faixa.
  List<Prova> get provasVisiveis {
    List<Prova> lista = provas;

    if (filtro == 'Pendentes') {
      lista = lista.where((p) => !p.concluida).toList();
    } else if (filtro == 'Concluídas') {
      lista = lista.where((p) => p.concluida).toList();
    }

    if (tipoEscolhido != null) {
      lista = lista.where((p) => p.tipo == tipoEscolhido).toList();
    }

    return lista;
  }

  // Remove a avaliação da lista ao segurar o card e exibe um aviso na tela.
  void removerProva(Prova prova) {
    setState(() {
      provas.remove(prova);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${prova.disciplina} removida')),
    );
  }

  // Conta quantas avaliações existem para um determinado tipo.
  int contar(TipoAvaliacao tipo) {
    return provas.where((p) => p.tipo == tipo).length;
  }

  // Alterna a seleção do tipo na faixa horizontal (tocar novamente limpa o filtro).
  void escolherTipo(TipoAvaliacao tipo) {
    setState(() {
      if (tipoEscolhido == tipo) {
        tipoEscolhido = null;
      } else {
        tipoEscolhido = tipo;
      }
    });
  }

  // Constrói a interface principal com resumo, filtros, faixa de tipos e lista.
  @override
  Widget build(BuildContext context) {
    final lista = provasVisiveis;

    return Scaffold(
      appBar: AppBar(
        title: const Text('CronoIFCE · Provas'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Feriados Nacionais 2026',
            icon: const Icon(Icons.event_available),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FeriadosPage()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          ResumoCard(
            total: total,
            pendentes: pendentes,
            concluidas: concluidas,
          ),
          FiltroBar(
            selecionado: filtro,
            onSelecionar: (opcao) {
              setState(() {
                filtro = opcao;
              });
            },
          ),
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              children: [
                CategoriaCard(
                  icone: iconeDoTipo(TipoAvaliacao.prova),
                  nome: 'Prova',
                  quantidade: contar(TipoAvaliacao.prova),
                  selecionado: tipoEscolhido == TipoAvaliacao.prova,
                  onTap: () => escolherTipo(TipoAvaliacao.prova),
                ),
                const SizedBox(width: 8),
                CategoriaCard(
                  icone: iconeDoTipo(TipoAvaliacao.trabalho),
                  nome: 'Trabalho',
                  quantidade: contar(TipoAvaliacao.trabalho),
                  selecionado: tipoEscolhido == TipoAvaliacao.trabalho,
                  onTap: () => escolherTipo(TipoAvaliacao.trabalho),
                ),
                const SizedBox(width: 8),
                CategoriaCard(
                  icone: iconeDoTipo(TipoAvaliacao.seminario),
                  nome: 'Seminário',
                  quantidade: contar(TipoAvaliacao.seminario),
                  selecionado: tipoEscolhido == TipoAvaliacao.seminario,
                  onTap: () => escolherTipo(TipoAvaliacao.seminario),
                ),
                const SizedBox(width: 8),
                CategoriaCard(
                  icone: iconeDoTipo(TipoAvaliacao.projeto),
                  nome: 'Projeto',
                  quantidade: contar(TipoAvaliacao.projeto),
                  selecionado: tipoEscolhido == TipoAvaliacao.projeto,
                  onTap: () => escolherTipo(TipoAvaliacao.projeto),
                ),
              ],
            ),
          ),
          Expanded(
            child: lista.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.event_note, size: 56, color: Colors.grey),
                        SizedBox(height: 12),
                        Text(
                          'Nenhuma avaliação por aqui',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text('Toque em + para adicionar'),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(14, 0, 14, 80),
                    itemCount: lista.length,
                    itemBuilder: (context, index) {
                      final prova = lista[index];
                      return ItemCard(
                        nome: prova.disciplina,
                        detalhe: '${prova.nomeTipo} · ${prova.data} · Peso ${prova.peso.toStringAsFixed(1)}',
                        icone: iconeDoTipo(prova.tipo),
                        status: prova.status,
                        concluida: prova.concluida,
                        onTap: () => abrirDetalhes(prova),
                        onLongPress: () => removerProva(prova),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        onPressed: abrirCadastro,
        child: const Icon(Icons.add),
      ),
    );
  }
}