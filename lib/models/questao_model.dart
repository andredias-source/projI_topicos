class Pergunta {
  final String enunciado;
  final List<String> alternativas;
  final int indiceCorreto;
  final String explicacao;

  Pergunta({
    required this.enunciado,
    required this.alternativas,
    required this.indiceCorreto,
    required this.explicacao,
  });
}

class NivelQuiz {
  final String titulo;
  final String descricao;
  final List<Pergunta> questoes;

  NivelQuiz({
    required this.titulo,
    required this.descricao,
    required this.questoes,
  });
}