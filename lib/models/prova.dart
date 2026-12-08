enum TipoAvaliacao { prova, trabalho, seminario, projeto }

class Prova {
  String disciplina;
  String data;
  TipoAvaliacao tipo;
  double peso;
  bool concluida;

  Prova(
    this.disciplina,
    this.data,
    this.tipo,
    this.peso, {
    this.concluida = false,
  });

  String get status => concluida ? 'Concluída' : 'Pendente';

  String get nomeTipo {
    switch (tipo) {
      case TipoAvaliacao.prova:
        return 'Prova';
      case TipoAvaliacao.trabalho:
        return 'Trabalho';
      case TipoAvaliacao.seminario:
        return 'Seminário';
      case TipoAvaliacao.projeto:
        return 'Projeto';
    }
  }

  void alternarStatus() {
    concluida = !concluida;
  }
}