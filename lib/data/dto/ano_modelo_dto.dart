import 'package:tabela_fipe/core/core.dart';

@immutable
class AnoModeloDTO {
  static const String CODIGO = 'codigo';
  static const String NOME = 'nome';

  final String codigo;
  final String nome;

  const AnoModeloDTO({required this.codigo, required this.nome});

  factory AnoModeloDTO.fromJson(Map<String, dynamic> json) => AnoModeloDTO(
        codigo: json.containsKey(CODIGO) && json[CODIGO] != null ? json[CODIGO] as String : '',
        nome: json.containsKey(NOME) && json[NOME] != null ? json[NOME] as String : '',
      );

  Map<String, dynamic> toJson() => {CODIGO: codigo, NOME: nome};

  AnoModeloDTO copyWith({String? codigo, String? nome}) => AnoModeloDTO(codigo: codigo ?? this.codigo, nome: nome ?? this.nome);

  factory AnoModeloDTO.fixture() => const AnoModeloDTO(codigo: '2022-3', nome: '2022 Diesel');
}
