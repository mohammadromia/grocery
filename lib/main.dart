import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:test_rightware/routers/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [SystemUiOverlay.bottom, SystemUiOverlay.top]);
  // await Future.wait([EasyLocalization.ensureInitialized()]);
  configureDependencies();
  runApp(MyApp());
}

void configureDependencies() {}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.deferToChild,
      onTap: () {
        final currentFocus = FocusManager.instance.primaryFocus;
        if (currentFocus?.hasPrimaryFocus == true) currentFocus?.unfocus();
      },
      child: MaterialApp.router(
        routerConfig: _appRouter.config(),
        debugShowCheckedModeBanner: false,

        title: 'test_rightware',
      ),
    );
  }
}
