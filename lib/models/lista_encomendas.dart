class ListaEncomendas {
  final String prospecao;
  final String ndos;
  final String nmdos;
  final String obrano;
  final String no;
  final String dataobra;
  final String nome;
  final String etotaldeb;
  final String bostamp;
  final String ncont;
  final String fechada;
  final String estab;
  final String certificado;
  final String atcud;
  final String paisAdquirente;
  final String tipoDocumento;
  final String dataemissao;
  final String documento;

  ListaEncomendas({
    required this.prospecao,
    required this.ndos,
    required this.nmdos,
    required this.obrano,
    required this.no,
    required this.dataobra,
    required this.nome,
    required this.etotaldeb,
    required this.bostamp,
    required this.ncont,
    required this.fechada,
    required this.estab,
    required this.certificado,
    required this.atcud,
    required this.paisAdquirente,
    required this.tipoDocumento,
    required this.dataemissao,
    required this.documento,

  });

  factory ListaEncomendas.fromJson(Map<String, dynamic> json) {
    return ListaEncomendas(
      prospecao: json['prospecao'] ?? '',
      ndos: json['ndos'] ?? '',
      nmdos: json['nmdos'] ?? '',
      obrano: json['obrano'] ?? '',
      no: json['no'] ?? '',
      dataobra: json['dataobra'] ?? '',
      nome: json['nome'] ?? '',
      etotaldeb: json['etotaldeb'] ?? '',
      bostamp: json['bostamp'] ?? '',
      ncont: json['ncont'] ?? '',
      fechada: json['fechada'] ?? '',
      estab: json['estab'] ?? '',
      certificado: json['certificado'] ?? '',
      atcud: json['ATCUD'] ?? '',
      paisAdquirente: json['paisAdquirente'] ?? '',
      tipoDocumento: json['tipo_documento'] ?? '',
      dataemissao: json['dataemissao'] ?? '',
      documento: json['documento'] ?? '',
    );
  }
}
