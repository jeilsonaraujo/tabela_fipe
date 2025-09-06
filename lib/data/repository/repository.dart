import 'package:tabela_fipe/core/core.dart';

class Repository {
  final HttpService _httpService;

  Repository(this._httpService);

  Future<List<MarcaDTO>> loadMarcas() async {
    final response = await _httpService.get('/carros/marcas');
    final data = response.data as List;

    return data.map((e) => MarcaDTO.fromJson(e)).toList();
  }
}
