import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/questao_model.dart';
import '../data/dados_quiz.dart';
import 'quiz_screen.dart';

class TelaResultado extends StatelessWidget {
  final NivelQuiz nivel;
  final int indexNivel;
  final int pontos;
  final int total;
  final Map<int, int> respostasUsuario;

  const TelaResultado({
    super.key,
    required this.nivel,
    required this.indexNivel,
    required this.pontos,
    required this.total,
    required this.respostasUsuario,
  });

  @override
  Widget build(BuildContext context) {
    final double porcentagem = (pontos / total) * 100;
    final bool aprovado = porcentagem >= 60;
    final bool existeProximo = indexNivel < niveisProgramacao.length - 1;

    _salvarProgresso(aprovado);

    return Scaffold(
      appBar: AppBar(title: const Text("Resultado Final"), automaticallyImplyLeading: false),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              aprovado ? Icons.emoji_events : Icons.sentiment_dissatisfied,
              size: 100,
              color: aprovado ? Colors.amber : Colors.grey,
            ),
            const SizedBox(height: 20),
            Text(
              aprovado ? "Parabéns!" : "Tente Novamente!",
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            Text(
              "${porcentagem.toStringAsFixed(0)}% de acerto",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: aprovado ? Colors.green : Colors.red,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              aprovado ? "Próximo nível liberado!" : "Mínimo de 60% para avançar.",
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 40),

            if (existeProximo)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: aprovado ? Colors.green : Colors.grey,
                    padding: const EdgeInsets.all(16),
                  ),
                  onPressed: aprovado
                      ? () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TelaQuiz(
                                nivel: niveisProgramacao[indexNivel + 1],
                                indexNivel: indexNivel + 1,
                              ),
                            ),
                          );
                        }
                      : null,
                  icon: Icon(aprovado ? Icons.lock_open : Icons.lock, color: Colors.white),
                  label: const Text("PRÓXIMO NÍVEL", style: TextStyle(color: Colors.white)),
                ),
              ),
            
            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(16)),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TelaQuiz(
                        nivel: nivel,
                        indexNivel: indexNivel,
                        respostasPrevia: respostasUsuario,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.visibility),
                label: const Text("VER RESPOSTAS E EXPLICAÇÕES"),
              ),
            ),

            const SizedBox(height: 15),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Voltar ao Menu Principal"),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _salvarProgresso(bool aprovado) async {
    final prefs = await SharedPreferences.getInstance();
    
    final Map<String, int> respostasStringKey = respostasUsuario.map((k, v) => MapEntry(k.toString(), v));
    await prefs.setString('respostas_nivel_$indexNivel', jsonEncode(respostasStringKey));

    if (aprovado) {
      int nivelAtualDesbloqueado = prefs.getInt('nivel_desbloqueado') ?? 0;
      if (indexNivel >= nivelAtualDesbloqueado) {
        await prefs.setInt('nivel_desbloqueado', indexNivel + 1);
      }
    }
  }
}