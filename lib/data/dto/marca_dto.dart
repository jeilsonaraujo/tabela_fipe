import 'package:flutter/material.dart';

@immutable
class MarcaDTO {
  static const String CODIGO = 'codigo';
  static const String NOME = 'nome';

  final String codigo;
  final String nome;

  const MarcaDTO({required this.codigo, required this.nome});

  factory MarcaDTO.fromJson(Map<String, dynamic> json) => MarcaDTO(
        codigo: json.containsKey(CODIGO) && json[CODIGO] != null ? json[CODIGO] as String : '',
        nome: json.containsKey(NOME) && json[NOME] != null ? json[NOME] as String : '',
      );

  Map<String, dynamic> toJson() => {CODIGO: codigo, NOME: nome};

  MarcaDTO copyWith({String? codigo, String? nome}) => MarcaDTO(codigo: codigo ?? this.codigo, nome: nome ?? this.nome);

  factory MarcaDTO.fixture() => const MarcaDTO(codigo: '1', nome: 'Acura');
}
