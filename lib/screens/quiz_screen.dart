import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/questao_model.dart';
import 'resultado_screen.dart';

class TelaQuiz extends StatefulWidget {
  final NivelQuiz nivel;
  final int indexNivel;
  final Map<int, int>? respostasPrevia;

  const TelaQuiz({
    super.key,
    required this.nivel,
    required this.indexNivel,
    this.respostasPrevia,
  });

  @override
  State<TelaQuiz> createState() => _TelaQuizState();
}

class _TelaQuizState extends State<TelaQuiz> {
  int _indiceAtual = 0;
  Map<int, int> _respostasUsuario = {};
  bool _modoRevisao = false;
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    if (widget.respostasPrevia != null) {
      _modoRevisao = true;
      _respostasUsuario = widget.respostasPrevia!;
      _carregando = false;
    } else {
      _verificarRespostasSalvas();
    }
  }

  Future<void> _verificarRespostasSalvas() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonRespostas = prefs.getString('respostas_nivel_${widget.indexNivel}');

    if (jsonRespostas != null) {
      final Map<String, dynamic> decoded = jsonDecode(jsonRespostas);
      setState(() {
        _respostasUsuario = decoded.map((key, value) => MapEntry(int.parse(key), value));
        _modoRevisao = true;
        _carregando = false;
      });
    } else {
      setState(() {
        _carregando = false;
      });
    }
  }

  void _selecionarOpcao(int indexOpcao) {
    if (_modoRevisao) return;
    setState(() {
      _respostasUsuario[_indiceAtual] = indexOpcao;
    });
  }

  void _proximaPergunta() {
    if (_indiceAtual < widget.nivel.questoes.length - 1) {
      setState(() {
        _indiceAtual++;
      });
    } else {
      if (_modoRevisao) {
        Navigator.pop(context);
      } else {
        _irParaResultados();
      }
    }
  }

  void _perguntaAnterior() {
    if (_indiceAtual > 0) {
      setState(() {
        _indiceAtual--;
      });
    }
  }

  void _irParaResultados() {
    int acertos = 0;
    _respostasUsuario.forEach((idx, resp) {
      if (resp == widget.nivel.questoes[idx].indiceCorreto) acertos++;
    });

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => TelaResultado(
          nivel: widget.nivel,
          indexNivel: widget.indexNivel,
          pontos: acertos,
          total: widget.nivel.questoes.length,
          respostasUsuario: _respostasUsuario,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_carregando) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final pergunta = widget.nivel.questoes[_indiceAtual];
    final bool respondeuAtual = _respostasUsuario.containsKey(_indiceAtual);
    final bool isUltima = _indiceAtual == widget.nivel.questoes.length - 1;

    return Scaffold(
      appBar: AppBar(
        title: Text(_modoRevisao ? "Revisão (Já Realizado)" : "Questão ${_indiceAtual + 1}"),
        backgroundColor: _modoRevisao ? Colors.orange : Colors.indigo,
        actions: [
          if (!_modoRevisao)
            TextButton(
              onPressed: _irParaResultados,
              child: const Text("Encerrar", style: TextStyle(color: Colors.white)),
            )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
             if(_modoRevisao)
               Container(
                 margin: const EdgeInsets.only(bottom: 20),
                 padding: const EdgeInsets.all(10),
                 color: Colors.orange[100],
                 child: const Row(
                   children: [
                     Icon(Icons.history, color: Colors.orange),
                     SizedBox(width: 10),
                     Expanded(child: Text("Você já completou este nível. Modo apenas leitura.")),
                   ],
                 ),
               ),

            LinearProgressIndicator(
              value: (_indiceAtual + 1) / widget.nivel.questoes.length,
              color: _modoRevisao ? Colors.orange : Colors.indigo,
              backgroundColor: Colors.grey[300],
            ),
            const SizedBox(height: 20),
            Text(
              pergunta.enunciado,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ...List.generate(pergunta.alternativas.length, (index) {
              Color corFundo = Colors.white;
              Color corBorda = Colors.grey.shade300;
              IconData? icone;

              if (_modoRevisao) {
                if (index == pergunta.indiceCorreto) {
                  corFundo = Colors.green.shade50;
                  corBorda = Colors.green;
                  icone = Icons.check_circle;
                } else if (index == _respostasUsuario[_indiceAtual]) {
                  corFundo = Colors.red.shade50;
                  corBorda = Colors.red;
                  icone = Icons.cancel;
                }
              } else if (_respostasUsuario[_indiceAtual] == index) {
                corFundo = Colors.indigo.shade50;
                corBorda = Colors.indigo;
              }

              return Card(
                color: corFundo,
                shape: RoundedRectangleBorder(
                  side: BorderSide(color: corBorda, width: 2),
                  borderRadius: BorderRadius.circular(10),
                ),
                margin: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  onTap: () => _selecionarOpcao(index),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(child: Text(pergunta.alternativas[index])),
                        if (icone != null) Icon(icone, color: corBorda),
                      ],
                    ),
                  ),
                ),
              );
            }),
            if (_modoRevisao) ...[
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Explicação:", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                    const SizedBox(height: 5),
                    Text(pergunta.explicacao),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _indiceAtual > 0
                    ? ElevatedButton(onPressed: _perguntaAnterior, child: const Text("Anterior"))
                    : const SizedBox(),
                ElevatedButton(
                  onPressed: (!respondeuAtual && !_modoRevisao) ? null : _proximaPergunta,
                  child: Text(isUltima ? (_modoRevisao ? "Sair" : "Finalizar") : "Próxima"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}