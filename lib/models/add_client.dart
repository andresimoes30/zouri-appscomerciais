class AddClient {
  final String nif;
  final String nome;
  final String morada;
  final String local;
  final String codpost;
  final String telefone;
  final String zona;
  final String vendedor;
  final String telemovel;
  final String email;
  final String obs;
  final String prospeccao;
  final String viesValido;
  final String nomeFiscal;
  final String pais;

  AddClient({
    required this.nif,
    required this.nome,
    required this.morada,
    required this.local,
    required this.codpost,
    required this.telefone,
    required this.zona,
    required this.vendedor,
    required this.telemovel,
    required this.email,
    required this.obs,
    required this.prospeccao,
    required this.viesValido,
    required this.nomeFiscal,
    required this.pais,
  });

  Map<String, dynamic> toJson() {
    return {
      "nif": nif.isEmpty ? "" : nif,
      "nome": nome.isEmpty ? "" : nome,
      "morada": morada.isEmpty ? "" : morada,
      "local": local.isEmpty ? "" : local,
      "codpost": codpost.isEmpty ? "" : codpost,
      "telefone": telefone.isEmpty ? "" : telefone,
      "zona": zona.isEmpty ? "" : zona,
      "vendedor": "1",
      "telemovel": telemovel.isEmpty ? "" : telemovel,
      "email": email.isEmpty ? "" : email,
      "obs": obs.isEmpty ? "" : obs,
      "prospeccao": "1",
      "vies_valido": "0",
      "nome_fiscal": nomeFiscal.isEmpty ? "" : nomeFiscal,
      "pais": pais.isEmpty ? "" : pais,
    };
  }
}
