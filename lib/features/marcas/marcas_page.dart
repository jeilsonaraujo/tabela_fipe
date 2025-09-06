import 'package:tabela_fipe/core/core.dart';
import 'package:tabela_fipe/features/marcas/marcas_view_model.dart';

class MarcasPage extends StatefulWidget {
  const MarcasPage({super.key});

  static Widget create() => ChangeNotifierProvider(create: (context) => MarcasViewModel(getIt<Repository>()), child: const MarcasPage());

  @override
  State<MarcasPage> createState() => _MarcasPageState();
}

class _MarcasPageState extends State<MarcasPage> {
  MarcasViewModel? _viewModel;
  MarcasViewModel get viewModel => _viewModel!;

  @override
  void initState() {
    super.initState();
    _viewModel = context.read<MarcasViewModel>();
    WidgetsBinding.instance.addPostFrameCallback((_) => viewModel.loadData());
  }

  @override
  Widget build(BuildContext context) {
    _viewModel = context.watch<MarcasViewModel>();

    return TFPage(
      appBar: AppBar(title: const Text('Marcas')),
      status: viewModel.status,
      child: ListView.builder(
        itemCount: viewModel.marcas.length,
        itemBuilder: (context, index) {
          final data = viewModel.marcas[index];
          return ItemRow(marca: data.nome, onTap: () => context.go('/marcas/marca_detail/${data.codigo}'));
        },
      ),
    );
  }
}
