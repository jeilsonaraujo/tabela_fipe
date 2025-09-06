import 'package:flutter/material.dart';
import 'package:tabela_fipe/features/marcas/marcas_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MarcasPage.create());
  }
}
