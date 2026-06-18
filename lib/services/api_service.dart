import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/jogo_model.dart';
import '../models/personagem_model.dart';

class ApiService {
  // -------------------- JOGOS --------------------
  final String baseUrlJogos =
      "https://x8ki-letl-twmt.n7.xano.io/api:itSpsjvc/jogocerto";

  // -------------------- PERSONAGENS --------------------
  final String baseUrlPersonagens =
      "https://x8ki-letl-twmt.n7.xano.io/api:itSpsjvc/personagemcerto";

  // -------------------- GET JOGOS --------------------
  Future<List<Jogo>> getJogos() async {
    final response = await http.get(Uri.parse(baseUrlJogos));

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final List data = decoded is List ? decoded : decoded['data'];

      return data.map<Jogo>((item) => Jogo.fromJson(item)).toList();
    } else {
      throw Exception("Erro ao buscar jogos");
    }
  }

  // -------------------- GET PERSONAGENS --------------------
  Future<List<Personagem>> getPersonagens() async {
    final response = await http.get(Uri.parse(baseUrlPersonagens));

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final List data = decoded is List ? decoded : decoded['data'];

      return data.map<Personagem>((item) => Personagem.fromJson(item)).toList();
    } else {
      throw Exception("Erro ao buscar personagens");
    }
  }
}