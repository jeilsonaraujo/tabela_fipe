import 'package:tabela_fipe/core/core.dart';

class Repository {
  final HttpService _httpService;

  Repository(this._httpService);

  Future<List<MarcaDTO>> loadMarcas() async {
    final response = await _httpService.get('/carros/marcas');
    final data = response.data as List;

    return data.map((e) => MarcaDTO.fromJson(e)).toList();
  }

  Future<List<ModelDTO>> loadModels({required String marca}) async {
    final response = await _httpService.get('/carros/marcas/$marca/modelos');
    final data = response.data['modelos'] as List;

    return data.map((e) => ModelDTO.fromJson(e)).toList();
  }

  Future<List<AnoModeloDTO>> loadAnoModelos({required String marca, required String modelo}) async {
    final response = await _httpService.get('/carros/marcas/$marca/modelos/$modelo/anos');
    final data = response.data as List;

    return data.map((e) => AnoModeloDTO.fromJson(e)).toList();
  }

  Future<DadosVeiculoDTO> loadVeiculoDetalhes({required String marca, required String modelo, required String ano}) async {
    final response = await _httpService.get('/carros/marcas/$marca/modelos/$modelo/anos/$ano');
    final data = response.data;

    return DadosVeiculoDTO.fromJson(data);
  }
}
