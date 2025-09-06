import 'package:tabela_fipe/core/core.dart';
import 'package:tabela_fipe/features/marca_detail/marca_details_view_model.dart';

class MarcaDetailsPage extends StatefulWidget {
  const MarcaDetailsPage({super.key});

  static Widget create({required String marca}) =>
      ChangeNotifierProvider(create: (context) => MarcaDetailsViewModel(getIt<Repository>(), marca: marca), child: const MarcaDetailsPage());

  @override
  State<MarcaDetailsPage> createState() => _MarcaDetailsPageState();
}

class _MarcaDetailsPageState extends State<MarcaDetailsPage> {
  MarcaDetailsViewModel? _viewModel;
  MarcaDetailsViewModel get viewModel => _viewModel!;

  @override
  void initState() {
    super.initState();
    _viewModel = context.read<MarcaDetailsViewModel>();
    WidgetsBinding.instance.addPostFrameCallback((_) => viewModel.loadData());
  }

  @override
  Widget build(BuildContext context) {
    _viewModel = context.watch<MarcaDetailsViewModel>();

    return TFPage(
      appBar: AppBar(title: const Text('Modelos')),
      status: viewModel.status,
      child: ListView.builder(
        itemCount: viewModel.marcas.length,
        itemBuilder: (context, index) {
          final data = viewModel.marcas[index];
          return ItemRow(marca: data.nome, onTap: () => context.go('/marcas/marca_detail/${viewModel.marca}/modelo_detail/${data.codigo}'));
        },
      ),
    );
  }
}
