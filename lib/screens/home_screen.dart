import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/dados_quiz.dart';
import 'quiz_screen.dart';
import 'boas_vindas_screen.dart';

class TelaHome extends StatefulWidget {
  const TelaHome({super.key});

  @override
  State<TelaHome> createState() => _TelaHomeState();
}

class _TelaHomeState extends State<TelaHome> {
  int _nivelDesbloqueado = 0;

  @override
  void initState() {
    super.initState();
    _carregarProgresso();
  }

  Future<void> _carregarProgresso() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _nivelDesbloqueado = prefs.getInt('nivel_desbloqueado') ?? 0;
    });
  }

  Future<void> _fazerLogout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); 
    
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const TelaBoasVindas()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Módulos de Estudo"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Sair e Resetar",
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text("Sair do Sistema"),
                  content: const Text("Isso irá apagar seu progresso atual. Deseja continuar?"),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Cancelar")),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(ctx);
                        _fazerLogout();
                      },
                      child: const Text("Sair", style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: niveisProgramacao.length,
        itemBuilder: (context, index) {
          final nivel = niveisProgramacao[index];
          final bool isBloqueado = index > _nivelDesbloqueado;

          return Card(
            elevation: isBloqueado ? 0 : 4,
            color: isBloqueado ? Colors.grey[300] : null,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: isBloqueado
                  ? () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Complete o nível anterior para desbloquear este!")),
                      );
                    }
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TelaQuiz(nivel: nivel, indexNivel: index),
                        ),
                      ).then((_) => _carregarProgresso());
                    },
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: isBloqueado ? Colors.grey : Colors.indigo.shade100,
                      child: isBloqueado
                          ? const Icon(Icons.lock, color: Colors.white, size: 20)
                          : Text("${index + 1}", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo)),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            nivel.titulo,
                            style: TextStyle(
                              fontSize: 18, 
                              fontWeight: FontWeight.bold,
                              color: isBloqueado ? Colors.grey[600] : null
                            ),
                          ),
                          Text(
                            isBloqueado ? "Bloqueado" : nivel.descricao,
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios, 
                      size: 16, 
                      color: isBloqueado ? Colors.grey : Colors.indigo
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}