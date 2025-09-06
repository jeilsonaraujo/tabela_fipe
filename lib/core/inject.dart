import 'package:dio/dio.dart';
import 'package:tabela_fipe/core/core.dart';

final getIt = GetIt.I;

setupInject() async {
  getIt.allowReassignment = true;
  final baseOptions = BaseOptions(baseUrl: 'https://parallelum.com.br/fipe/api/v1/');

  await getIt.reset();

  getIt.registerLazySingleton<Dio>(() => Dio(baseOptions));

  getIt.registerLazySingleton<HttpService>(() => HttpService(getIt<Dio>()));

  getIt.registerLazySingleton<Repository>(() => Repository(getIt<HttpService>()));

  await Future.delayed(const Duration(seconds: 3));
}
