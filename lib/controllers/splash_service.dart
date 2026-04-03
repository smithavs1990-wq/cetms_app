import 'dart:async';
import 'package:get/get.dart';
import '../resources/routes/route_names.dart';

class SplashServices {
  isLogin() async {
    Timer(const Duration(seconds: 3),
            () => Get.offAndToNamed(RouteNames.loginView));
  }
}