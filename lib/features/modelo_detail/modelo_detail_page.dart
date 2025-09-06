import 'package:tabela_fipe/core/core.dart';
import 'package:tabela_fipe/features/modelo_detail/modelo_detail_view_model.dart';

class ModeloDetailsPage extends StatefulWidget {
  const ModeloDetailsPage({super.key});

  static Widget create({required String marca, required String modelo}) => ChangeNotifierProvider(
        create: (context) => ModeloDetailsViewModel(getIt<Repository>(), marca: marca, modelo: modelo),
        child: const ModeloDetailsPage(),
      );

  @override
  State<ModeloDetailsPage> createState() => _ModeloDetailsPageState();
}

class _ModeloDetailsPageState extends State<ModeloDetailsPage> {
  ModeloDetailsViewModel? _viewModel;
  ModeloDetailsViewModel get viewModel => _viewModel!;

  @override
  void initState() {
    super.initState();
    _viewModel = context.read<ModeloDetailsViewModel>();
    WidgetsBinding.instance.addPostFrameCallback((_) => viewModel.loadData());
  }

  @override
  Widget build(BuildContext context) {
    _viewModel = context.watch<ModeloDetailsViewModel>();

    return TFPage(
      appBar: AppBar(title: const Text('Modelos por ano')),
      status: viewModel.status,
      child: ListView.builder(
        itemCount: viewModel.anoModelos.length,
        itemBuilder: (context, index) {
          final data = viewModel.anoModelos[index];
          return ItemRow(marca: data.nome, onTap: () => context.go('/marcas/marca_detail/${viewModel.marca}/modelo_detail/${viewModel.modelo}/ano/${data.codigo}'));
        },
      ),
    );
  }
}
