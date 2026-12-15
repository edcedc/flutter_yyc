import 'package:common/base/route/a_route.dart';
import 'package:flutter_yyc/mvvm/repository/login_repo.dart';
import 'package:flutter_yyc/mvvm/repository/wan_android_repo.dart';
import 'package:flutter_yyc/mvvm/controller/controller_login.dart';
import 'package:flutter_yyc/mvvm/controller/controller_main.dart';
import 'package:flutter_yyc/mvvm/controller/controller_splash.dart';
import 'package:flutter_yyc/mvvm/controller/controller_test_api.dart';
import 'package:flutter_yyc/mvvm/page/page_main.dart';
import 'package:flutter_yyc/mvvm/page/page_splash.dart';
import 'package:flutter_yyc/mvvm/page/page_test_api.dart';
import 'package:get/get.dart';

import '../config/token_manager.dart';
import '../mvvm/page/login/page_login.dart';

/// 路由注册 + 页面跳转统一入口
class UIHelper extends ARoute {
  static const String _splash = '/splash';
  static const String _login = '/login';
  static const String _main = '/main';
  static const String _test = '/test';

  @override
  List<GetPage> getPages() => [
        GetPage(
          name: _splash,
          page: () => const PageSplash(),
          binding: BindingsBuilder(() {
            if (Get.isRegistered<ControllerSplash>()) {
              Get.delete<ControllerSplash>(force: true);
            }
            Get.put(ControllerSplash());
          }),
        ),
        GetPage(
          name: _login,
          page: () => const PageLogin(),
          binding: BindingsBuilder(() {
            Get.lazyPut(() => ControllerLogin());
            Get.lazyPut(() => LoginRepo());
          }),
        ),
        GetPage(
          name: _main,
          page: () => const PageMain(),
          binding: BindingsBuilder(() {
            Get.lazyPut(() => ControllerMain());
          }),
        ),
        GetPage(
          name: _test,
          page: () => const PageTestApi(),
          binding: BindingsBuilder(() {
            Get.lazyPut(() => WanAndroidRepo());
            Get.lazyPut(() => ControllerTestApi());
          }),
        ),
      ];

  @override
  String initialRoute = _splash;

  @override
  String? loginRoute = _login;

  // ---------- 跳转 ----------

  /// 登录（清空栈，默认延迟 1s）
  static void startLogin({Duration delay = const Duration(seconds: 1)}) {
    TokenManager.clear();
    Future.delayed(delay, () {
      Get.offAllNamed(_login);
    });
  }

  /// 主页（清空栈，默认延迟 1s）
  static void startMain({Duration delay = const Duration(seconds: 1)}) {
    Future.delayed(delay, () {
      Get.offAllNamed(_main);
    });
  }

  /// 接口调试页
  static void startTest({Duration delay = Duration.zero}) {
    Future.delayed(delay, () {
      Get.offAllNamed(_test);
    });
  }

  static void closePage() {
    Get.back();
  }
}
