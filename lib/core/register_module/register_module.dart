import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:injectable/injectable.dart';
import 'package:test_rightware/core/funcs/funcs_print.dart';
import 'package:test_rightware/routers/app_router.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  AppRouter get appRouter => AppRouter();

  @lazySingleton
  Dio get dio => Dio()
    ..options.connectTimeout = const Duration(seconds: 30)
    ..options.receiveTimeout = const Duration(seconds: 30)
    ..interceptors.add(_getCustomInterceptor());

  InterceptorsWrapper _getCustomInterceptor() => InterceptorsWrapper(
    onRequest: (options, handler) async {
      options.headers['secretKey'] =dotenv.get('SECRETKEY');
      plog(options.uri);
      if (options.data != null) plog(options.data);
      handler.next(options);
    },
    onResponse: (res, handler) {
      plog(res.data);
      handler.next(res);
    },
  );
}
