import 'package:tabela_fipe/core/core.dart';

@immutable
class DadosVeiculoDTO {
  static const String TIPO_VEICULO = 'TipoVeiculo';
  static const String VALOR = 'Valor';
  static const String MARCA = 'Marca';
  static const String MODELO = 'Modelo';
  static const String ANO_MODELO = 'AnoModelo';
  static const String COMBUSTIVEL = 'Combustivel';
  static const String CODIGO_FIPE = 'CodigoFipe';
  static const String MES_REFERENCIA = 'MesReferencia';
  static const String SIGLA_COMBUSTIVEL = 'SiglaCombustivel';

  final int tipoVeiculo;
  final String valor;
  final String marca;
  final String modelo;
  final int anoModelo;
  final String combustivel;
  final String codigoFipe;
  final String mesReferencia;
  final String siglaCombustivel;

  const DadosVeiculoDTO({
    required this.tipoVeiculo,
    required this.valor,
    required this.marca,
    required this.modelo,
    required this.anoModelo,
    required this.combustivel,
    required this.codigoFipe,
    required this.mesReferencia,
    required this.siglaCombustivel,
  });

  factory DadosVeiculoDTO.fromJson(Map<String, dynamic> json) => DadosVeiculoDTO(
        tipoVeiculo: json.containsKey(TIPO_VEICULO) && json[TIPO_VEICULO] != null ? json[TIPO_VEICULO] as int : 0,
        valor: json.containsKey(VALOR) && json[VALOR] != null ? json[VALOR] as String : '',
        marca: json.containsKey(MARCA) && json[MARCA] != null ? json[MARCA] as String : '',
        modelo: json.containsKey(MODELO) && json[MODELO] != null ? json[MODELO] as String : '',
        anoModelo: json.containsKey(ANO_MODELO) && json[ANO_MODELO] != null ? json[ANO_MODELO] as int : 0,
        combustivel: json.containsKey(COMBUSTIVEL) && json[COMBUSTIVEL] != null ? json[COMBUSTIVEL] as String : '',
        codigoFipe: json.containsKey(CODIGO_FIPE) && json[CODIGO_FIPE] != null ? json[CODIGO_FIPE] as String : '',
        mesReferencia: json.containsKey(MES_REFERENCIA) && json[MES_REFERENCIA] != null ? json[MES_REFERENCIA] as String : '',
        siglaCombustivel: json.containsKey(SIGLA_COMBUSTIVEL) && json[SIGLA_COMBUSTIVEL] != null ? json[SIGLA_COMBUSTIVEL] as String : '',
      );

  Map<String, dynamic> toJson() => {
        TIPO_VEICULO: tipoVeiculo,
        VALOR: valor,
        MARCA: marca,
        MODELO: modelo,
        ANO_MODELO: anoModelo,
        COMBUSTIVEL: combustivel,
        CODIGO_FIPE: codigoFipe,
        MES_REFERENCIA: mesReferencia,
        SIGLA_COMBUSTIVEL: siglaCombustivel,
      };

  DadosVeiculoDTO copyWith({
    int? tipoVeiculo,
    String? valor,
    String? marca,
    String? modelo,
    int? anoModelo,
    String? combustivel,
    String? codigoFipe,
    String? mesReferencia,
    String? siglaCombustivel,
  }) =>
      DadosVeiculoDTO(
        tipoVeiculo: tipoVeiculo ?? this.tipoVeiculo,
        valor: valor ?? this.valor,
        marca: marca ?? this.marca,
        modelo: modelo ?? this.modelo,
        anoModelo: anoModelo ?? this.anoModelo,
        combustivel: combustivel ?? this.combustivel,
        codigoFipe: codigoFipe ?? this.codigoFipe,
        mesReferencia: mesReferencia ?? this.mesReferencia,
        siglaCombustivel: siglaCombustivel ?? this.siglaCombustivel,
      );

  factory DadosVeiculoDTO.fixture() => const DadosVeiculoDTO(
        tipoVeiculo: 1,
        valor: 'R\$ 91.878,00',
        marca: 'VW - VolksWagen',
        modelo: 'AMAROK High.CD 2.0 16V TDI 4x4 Dies. Aut',
        anoModelo: 2014,
        combustivel: 'Diesel',
        codigoFipe: '005340-6',
        mesReferencia: 'setembro de 2025',
        siglaCombustivel: 'D',
      );
  factory DadosVeiculoDTO.empty() => const DadosVeiculoDTO(
        tipoVeiculo: 0,
        valor: '',
        marca: '',
        modelo: '',
        anoModelo: 0000,
        combustivel: '',
        codigoFipe: '',
        mesReferencia: '',
        siglaCombustivel: '',
      );
}
