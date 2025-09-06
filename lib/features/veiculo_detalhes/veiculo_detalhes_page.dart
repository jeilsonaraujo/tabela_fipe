import 'package:tabela_fipe/core/core.dart';
import 'package:tabela_fipe/features/veiculo_detalhes/veiculo_detalhes_view_model.dart';

class VeiculoDetalhesPage extends StatefulWidget {
  const VeiculoDetalhesPage({super.key});

  static Widget create({required String marca, required String ano, required String modelo}) => ChangeNotifierProvider(
      create: (context) => VeiculoDetalhesViewModel(getIt<Repository>(), marca: marca, ano: ano, modelo: modelo), child: const VeiculoDetalhesPage());

  @override
  State<VeiculoDetalhesPage> createState() => _VeiculoDetalhesPageState();
}

class _VeiculoDetalhesPageState extends State<VeiculoDetalhesPage> {
  VeiculoDetalhesViewModel? _viewModel;
  VeiculoDetalhesViewModel get viewModel => _viewModel!;

  @override
  void initState() {
    super.initState();
    _viewModel = context.read<VeiculoDetalhesViewModel>();
    WidgetsBinding.instance.addPostFrameCallback((_) => viewModel.loadData());
  }

  @override
  Widget build(BuildContext context) {
    _viewModel = context.watch<VeiculoDetalhesViewModel>();

    return TFPage(
      appBar: AppBar(),
      status: viewModel.status,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Marca:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
              ),
              SizedBox(width: 8),
              Text(viewModel.dadosVeiculo.marca, style: TextStyle(fontSize: 18)),
            ],
          ),
          Wrap(crossAxisAlignment: WrapCrossAlignment.end, children: [
            Text(
              'Modelo:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
            ),
            SizedBox(width: 8),
            Text(viewModel.dadosVeiculo.modelo, maxLines: 3, style: TextStyle(fontSize: 18)),
          ]),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(
              'Valor:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
            ),
            SizedBox(width: 8),
            Text(viewModel.dadosVeiculo.valor, style: TextStyle(fontSize: 18)),
          ]),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(
              'Ano:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
            ),
            SizedBox(width: 8),
            Text(viewModel.dadosVeiculo.anoModelo.toString(), style: TextStyle(fontSize: 18)),
          ]),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(
              'Combustível:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
            ),
            SizedBox(width: 8),
            Text(viewModel.dadosVeiculo.combustivel, style: TextStyle(fontSize: 18)),
          ]),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(
              'Código Fipe:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
            ),
            SizedBox(width: 8),
            Text(viewModel.dadosVeiculo.codigoFipe, style: TextStyle(fontSize: 18)),
          ]),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(
              'Sigla Combustível:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
            ),
            SizedBox(width: 8),
            Text(viewModel.dadosVeiculo.siglaCombustivel, style: TextStyle(fontSize: 18)),
          ]),
          SizedBox(height: 24),
          Divider(),
          SizedBox(height: 24),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Spacer(),
            Text('Mês Referência:', style: TextStyle(fontSize: 14)),
            SizedBox(width: 8),
            Text(viewModel.dadosVeiculo.mesReferencia.toUpperCase(), style: TextStyle(fontSize: 14)),
            Spacer(),
          ]),
        ],
      ),
    );
  }
}
