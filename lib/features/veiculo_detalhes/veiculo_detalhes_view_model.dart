import 'package:tabela_fipe/core/core.dart';

class VeiculoDetalhesViewModel with ChangeNotifier {
  final Repository repository;

  VeiculoDetalhesViewModel(this.repository, {required this.marca, required this.ano, required this.modelo});
  final String marca;
  final String ano;
  final String modelo;
  DadosVeiculoDTO dadosVeiculo = DadosVeiculoDTO.empty();

  ViewStatus status = ViewStatus.loading;

  loadData() async {
    try {
      emitLoading();
      dadosVeiculo = await repository.loadVeiculoDetalhes(marca: marca, modelo: modelo, ano: ano);

      emitContent();
    } catch (error, stackTrace) {
      debugPrint("$error, $stackTrace");
      emitError();
    }
  }

  emitLoading() {
    status = ViewStatus.loading;
    notifyListeners();
  }

  emitError() {
    status = ViewStatus.error;
    notifyListeners();
  }

  emitContent() {
    status = ViewStatus.content;
    notifyListeners();
  }

  emitEmpty() {
    status = ViewStatus.empty;
    notifyListeners();
  }
}
