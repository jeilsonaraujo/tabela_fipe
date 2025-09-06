import 'package:tabela_fipe/core/core.dart';

@immutable
class ModelDTO {
  static const String CODIGO = 'codigo';
  static const String NOME = 'nome';

  final int codigo;
  final String nome;

  const ModelDTO({required this.codigo, required this.nome});

  factory ModelDTO.fromJson(Map<String, dynamic> json) => ModelDTO(
        codigo: json.containsKey(CODIGO) && json[CODIGO] != null
            ? json[CODIGO] as int
            : 0,
        nome: json.containsKey(NOME) && json[NOME] != null
            ? json[NOME] as String
            : '',
      );

  Map<String, dynamic> toJson() => {CODIGO: codigo, NOME: nome};

  ModelDTO copyWith({int? codigo, String? nome}) =>
      ModelDTO(codigo: codigo ?? this.codigo, nome: nome ?? this.nome);

  factory ModelDTO.fixture() => const ModelDTO(
      codigo: 5586, nome: 'AMAROK CD2.0 16V/S CD2.0 16V TDI 4x4 Die');
}
