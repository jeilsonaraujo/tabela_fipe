import 'package:tabela_fipe/app.dart';
import 'package:tabela_fipe/core/core.dart';

void main() async {
  runApp(SplashScreen());
  await setupInject();
  runApp(App());
}
