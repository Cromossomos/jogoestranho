class Jogo {
  final int id;
  final String nomeJogo;
  final String criador;
  final String genero;

  Jogo({
    required this.id,
    required this.nomeJogo,
    required this.criador,
    required this.genero,
  });

  factory Jogo.fromJson(Map<String, dynamic> json) {
    return Jogo(
      id: json['id'] ?? 0,
      nomeJogo: json['nome_jogo'] ?? '',
      criador: json['criador'] ?? '',
      genero: json['genero'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome_jogo': nomeJogo,
      'criador': criador,
      'genero': genero,
    };
  }
}