import 'package:tabela_fipe/core/core.dart';
import 'package:tabela_fipe/features/marca_detail/marca_details_page.dart';
import 'package:tabela_fipe/features/marcas/marcas_page.dart';
import 'package:tabela_fipe/features/modelo_detail/modelo_detail_page.dart';
import 'package:tabela_fipe/features/veiculo_detalhes/veiculo_detalhes_page.dart';

final router = GoRouter(
  initialLocation: '/marcas',
  routes: [
    GoRoute(
      path: '/marcas',
      builder: (context, state) => MarcasPage.create(),
      routes: [
        GoRoute(
          path: '/marca_detail/:marca',
          builder: (context, state) {
            final marca = state.pathParameters['marca'] ?? '';
            return MarcaDetailsPage.create(marca: marca);
          },
          routes: [
            GoRoute(
                path: '/modelo_detail/:modelo',
                builder: (context, state) {
                  final marca = state.pathParameters['marca'] ?? '';
                  final modelo = state.pathParameters['modelo'] ?? '';
                  return ModeloDetailsPage.create(marca: marca, modelo: modelo);
                },
                routes: [
                  GoRoute(
                    path: '/ano/:ano',
                    builder: (context, state) {
                      final marca = state.pathParameters['marca'] ?? '';
                      final modelo = state.pathParameters['modelo'] ?? '';
                      final ano = state.pathParameters['ano'] ?? '';
                      return VeiculoDetalhesPage.create(marca: marca, modelo: modelo, ano: ano);
                    },
                  ),
                ]),
          ],
        ),
      ],
    ),
  ],
);
