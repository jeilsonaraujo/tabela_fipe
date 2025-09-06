import 'package:tabela_fipe/core/core.dart';

class TFPage extends StatelessWidget {
  final Widget child;
  final PreferredSizeWidget? appBar;
  final ViewStatus status;
  const TFPage({super.key, required this.child, required this.status, this.appBar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Builder(
          builder: (context) {
            if (status.isLoading) return const Center(child: CircularProgressIndicator());

            if (status.isEmpty) return const Center(child: Text('Nenhum dado encontrado'));

            if (status.isError) return const Center(child: Text('Ocorreu um erro'));

            return child;
          },
        ),
      ),
    );
  }
}
