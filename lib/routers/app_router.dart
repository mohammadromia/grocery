
import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:test_rightware/routers/app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page|Screen,Route')
class AppRouter extends RootStackRouter implements AutoRouteGuard {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: InitRoute.page,
      initial: true,

    ),
  ];

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    // TODO: implement onNavigation
  }
}
