import 'package:tabela_fipe/core/core.dart';

class MarcaDetailsViewModel with ChangeNotifier {
  final Repository repository;

  MarcaDetailsViewModel(this.repository, {required this.marca});
  final String marca;
  List<ModelDTO> marcas = [];
  ViewStatus status = ViewStatus.loading;

  loadData() async {
    try {
      emitLoading();
      marcas = await repository.loadModels(marca: marca);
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
