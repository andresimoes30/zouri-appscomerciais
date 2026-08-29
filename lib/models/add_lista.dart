import 'dart:io';

class AddLista {
  final String descricao;
  final String responsavel;
  final List<File> fotos;

  AddLista({
    required this.descricao,
    required this.responsavel,
    required this.fotos,
  });

  Map<String, dynamic> toJson() {
    return {
      "cc_texto": descricao.isEmpty ? "" : descricao,
      "cc_responsavel": responsavel.isEmpty ? "" : responsavel,
      "cc_fotos": fotos.map((foto) => foto.path).toList(),
    };
  }
}
