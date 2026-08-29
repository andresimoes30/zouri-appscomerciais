import 'dart:io';

class Reclamacao {
  static int _idCounter = 0;

  final int id;
  final String responsavel;
  final String descricao;
  final String resposta;
  final File? imagem;
  final DateTime data;

  Reclamacao({
    required this.responsavel,
    required this.descricao,
    required this.resposta,
    this.imagem,
    required this.data,
  }) : id = ++_idCounter;

  static void resetIdCounter() {
    _idCounter = 0;
  }
}
