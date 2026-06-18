class Personagem {
  final int id;
  final String nomePersonagem;
  final int jogoId;

  Personagem({
    required this.id,
    required this.nomePersonagem,
    required this.jogoId,
  });

  factory Personagem.fromJson(Map<String, dynamic> json) {
    return Personagem(
      id: json['id'] ?? 0,
      nomePersonagem: json['nome_personagem'] ?? '',
      jogoId: json['jogo_id'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome_personagem': nomePersonagem,
      'jogo_id': jogoId,
    };
  }
}