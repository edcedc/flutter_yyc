import 'package:common/base/route/a_route.dart';
import 'package:flutter_yyc/mvvm/repository/login_repo.dart';
import 'package:flutter_yyc/mvvm/repository/transfer_repo.dart';
import 'package:flutter_yyc/mvvm/repository/wan_android_repo.dart';
import 'package:flutter_yyc/mvvm/controller/controller_demo_list.dart';
import 'package:flutter_yyc/mvvm/controller/controller_login.dart';
import 'package:flutter_yyc/mvvm/controller/controller_main.dart';
import 'package:flutter_yyc/mvvm/controller/controller_splash.dart';
import 'package:flutter_yyc/mvvm/controller/controller_test_api.dart';
import 'package:flutter_yyc/mvvm/page/page_demo_list.dart';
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
  static const String _demoList = '/demo_list';

  @override
  List<GetPage> getPages() => [
        GetPage(
          name: _splash,
          page: () => const PageSplash(),
          binding: BindingsBuilder(() {
            if (!Get.isRegistered<LoginRepo>()) {
              Get.put(LoginRepo(), permanent: true);
            }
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
            if (!Get.isRegistered<LoginRepo>()) {
              Get.put(LoginRepo(), permanent: true);
            }
            Get.lazyPut(() => ControllerLogin());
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
            Get.lazyPut(() => TransferRepo());
            Get.lazyPut(() => ControllerTestApi());
          }),
        ),
        GetPage(
          name: _demoList,
          page: () => const PageDemoList(),
          binding: BindingsBuilder(() {
            Get.lazyPut(() => ControllerDemoList());
          }),
        ),
      ];

  @override
  String initialRoute = _splash;

  @override
  String? loginRoute = _login;

  static void startLogin({
    Duration delay = const Duration(seconds: 1),
    bool clearSession = true,
    bool clearCredentials = false,
  }) {
    if (clearCredentials) {
      TokenManager.clear();
    } else if (clearSession) {
      TokenManager.clearSession();
    }
    Future.delayed(delay, () {
      if (Get.isRegistered<ControllerLogin>()) {
        Get.delete<ControllerLogin>(force: true);
      }
      Get.offAllNamed(_login);
    });
  }

  static void startMain({Duration delay = const Duration(seconds: 1)}) {
    Future.delayed(delay, () {
      Get.offAllNamed(_main);
    });
  }

  static void startTest({Duration delay = Duration.zero}) {
    Future.delayed(delay, () {
      Get.offAllNamed(_test);
    });
  }

  /// 列表示例（TitleBar + 原生下拉刷新）
  static void startDemoList({Duration delay = Duration.zero}) {
    Future.delayed(delay, () {
      Get.offAllNamed(_demoList);
    });
  }

  static void closePage() {
    Get.back();
  }
}
