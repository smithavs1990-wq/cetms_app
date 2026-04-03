import 'package:cetms_app/resources/routes/route_names.dart';
import 'package:get/get.dart';
import '../../views/dashboard/dashboard.dart';
import '../../views/login/screen_login.dart';
import '../../views/splash_screen/splash_screen.dart';
class AppRoutes {
  static appRoutes() => [
    GetPage(
        name: RouteNames.splashScreen,
        page: () => const ScreenSplash(),
        transitionDuration: const Duration(milliseconds: 250),
        transition: Transition.leftToRight),
    GetPage(
        name: RouteNames.loginView,
        page: () =>  ScreenLogin(),
        // transitionDuration: const Duration(milliseconds: 250),
        // transition: Transition.leftToRight
  ),
    GetPage(
        name: RouteNames.dashboardView,
        page: () => const ScreenDashboard(),
        transitionDuration: const Duration(milliseconds: 250),
        transition: Transition.leftToRight),

    // GetPage(
    //     name: RouteNames.wrkdropdown,
    //     page: () => WorkDropdown(),
    //     transitionDuration: const Duration(milliseconds: 250),
    //     transition: Transition.leftToRight),
  // GetPage(
  //     name: RouteNames.museumdash ,
  //     page: () => const MuseumDashboard(),
  //     transitionDuration: const Duration(milliseconds: 250),
  //     transition: Transition.leftToRight),

  ];
}
