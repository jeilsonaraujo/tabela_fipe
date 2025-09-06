import 'package:tabela_fipe/core/core.dart';

class ModeloDetailsViewModel with ChangeNotifier {
  final Repository repository;

  ModeloDetailsViewModel(this.repository, {required this.marca, required this.modelo});
  final String marca;
  final String modelo;

  List<AnoModeloDTO> anoModelos = [];
  ViewStatus status = ViewStatus.loading;

  loadData() async {
    try {
      emitLoading();
      anoModelos = await repository.loadAnoModelos(marca: marca, modelo: modelo);
      anoModelos.isEmpty ? emitEmpty() : emitContent();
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
