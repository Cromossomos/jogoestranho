import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/personagem_model.dart';

class PersonagensScreen extends StatefulWidget {
  const PersonagensScreen({super.key});

  @override
  State<PersonagensScreen> createState() => _PersonagensScreenState();
}

class _PersonagensScreenState extends State<PersonagensScreen> {
  final ApiService api = ApiService();

  late Future<List<Personagem>> personagens;

  @override
  void initState() {
    super.initState();
    personagens = api.getPersonagens();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Personagens")),
      body: FutureBuilder<List<Personagem>>(
        future: personagens,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Nenhum personagem encontrado"));
          }

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final p = snapshot.data![index];

              return ListTile(
                title: Text(p.nomePersonagem),
                subtitle: Text("Jogo ID: ${p.jogoId}"),
              );
            },
          );
        },
      ),
    );
  }
}