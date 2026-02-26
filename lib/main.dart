import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:test_rightware/core/di/locator.dart';
import 'package:test_rightware/routers/app_router.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [SystemUiOverlay.bottom, SystemUiOverlay.top]);
  await Future.wait([dotenv.load(fileName: ".env"), configurationDependencies()]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.deferToChild,
      onTap: () {
        final currentFocus = FocusManager.instance.primaryFocus;
        if (currentFocus?.hasPrimaryFocus == true) currentFocus?.unfocus();
      },
      child: MaterialApp.router(
        routerConfig: getIt<AppRouter>().config(),
        debugShowCheckedModeBanner: false,
        title: 'rightware',
      ),
    );
  }
}
