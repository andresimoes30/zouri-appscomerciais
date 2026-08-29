class Client {
  final String responsavel;
  final String nome;
  final String morada;
  final String local;
  final String codpost;
  final String telefone;
  final String fax;
  final String plafond;
  final String ncont;
  final String zona;
  final String vendedor;
  final String no;
  final String saldo;
  final String tlmvl;
  final String estab;
  final String preco;
  final String area;
  final String email;
  final String numVendedor;
  final String limiteIdadeSaldo;
  final String bloqueado;
  final String obs;
  final String descontoLinha;
  final String desconto;
  final List<String> reclamacoes;

  Client({
    required this.responsavel,
    required this.nome,
    required this.morada,
    required this.local,
    required this.codpost,
    required this.telefone,
    required this.fax,
    required this.plafond,
    required this.ncont,
    required this.zona,
    required this.vendedor,
    required this.no,
    required this.saldo,
    required this.tlmvl,
    required this.estab,
    required this.preco,
    required this.area,
    required this.email,
    required this.numVendedor,
    required this.limiteIdadeSaldo,
    required this.bloqueado,
    required this.obs,
    required this.descontoLinha,
    required this.desconto,
    required this.reclamacoes,
  });

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      responsavel: json['responsavel'] ?? '',
      nome: json['nome'] ?? '',
      morada: json['morada'] ?? '',
      local: json['local'] ?? '',
      codpost: json['codpost'] ?? '',
      telefone: json['telefone'] ?? '',
      fax: json['fax'] ?? '',
      plafond: json['plafond'] ?? '',
      ncont: json['ncont'] ?? '',
      zona: json['zona'] ?? '',
      vendedor: json['vendedor'] ?? '',
      no: json['no'] ?? '',
      saldo: json['saldo'] ?? '',
      tlmvl: json['tlmvl'] ?? '',
      estab: json['estab'] ?? '',
      preco: json['preco'] ?? '',
      area: json['area'] ?? '',
      email: json['email'] ?? '',
      numVendedor: json['num_vendedor'] ?? '',
      limiteIdadeSaldo: json['limiteidadesaldo'] ?? '',
      bloqueado: json['bloqueado'] ?? '',
      obs: json['obs'] ?? '',
      descontoLinha: json['desconto_linha'] ?? '',
      desconto: json['desconto'] ?? '',
      reclamacoes: [], 
    );
  }
}
