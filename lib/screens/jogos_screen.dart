import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/jogo_model.dart';

class JogosScreen extends StatefulWidget {
  const JogosScreen({super.key});

  @override
  State<JogosScreen> createState() => _JogosScreenState();
}

class _JogosScreenState extends State<JogosScreen> {
  final ApiService api = ApiService();

  late Future<List<Jogo>> jogos;

  @override
  void initState() {
    super.initState();
    jogos = api.getJogos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Jogos"),
      ),
      body: FutureBuilder<List<Jogo>>(
        future: jogos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Erro ao carregar jogos"));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Nenhum jogo encontrado"));
          }

          final lista = snapshot.data!;

          return ListView.builder(
            itemCount: lista.length,
            itemBuilder: (context, index) {
              final jogo = lista[index];

              return ListTile(
                title: Text(jogo.nomeJogo),
                subtitle: Text("${jogo.criador} • ${jogo.genero}"),
              );
            },
          );
        },
      ),
    );
  }
}