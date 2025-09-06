import 'package:tabela_fipe/core/core.dart';

class MarcasViewModel with ChangeNotifier {
  final Repository repository;

  MarcasViewModel(this.repository);
  List<MarcaDTO> marcas = [];
  ViewStatus status = ViewStatus.loading;

  loadMarcas() async {
    try {
      emitLoading();
      marcas = await repository.loadMarcas();
      marcas.isEmpty ? emitEmpty() : emitContent();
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
