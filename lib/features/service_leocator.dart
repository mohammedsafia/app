import "package:app/features/DioFactory.dart";
import "package:app/features/auth/auth_web_service.dart";
import "package:app/features/auth/data.dart/auth_repo.dart";
import "package:dio/dio.dart";
import"package:get_it/get_it.dart";
GetIt getIt = GetIt.instance;

 setupLocator() {
  getIt.registerSingleton<Dio>(DioFactory().dio);
  getIt.registerSingleton(()=> AuthWebService());
  getIt.registerSingleton(() => AuthRepo(AuthWebService()));

}