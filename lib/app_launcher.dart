import 'dart:async';

import 'package:common/common/ext/storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_yyc/api/ui_helper.dart';
import 'package:flutter_yyc/mar/my_app.dart';
import 'package:flutter_yyc/strategy/base_sample_launcher_strategy.dart';

/// 启动编排：只做引擎 / 存储 / 系统栏等「跑起来之前」的事。
/// 环境变量 BuildConfig 统一由 [MyApp.buildConfig] 写入，避免与 MyApp 重复。
class AppLauncher {
  static void launch(BaseSampleLauncherStrategy launcherStrategy) {
    WidgetsFlutterBinding.ensureInitialized();

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        systemNavigationBarColor: Color(0xFFFFFFFF),
        systemNavigationBarIconBrightness: Brightness.dark,
        systemNavigationBarDividerColor: Color(0xFFFFFFFF),
      ),
    );
    // 脚手架默认竖屏；业务需要横屏时再放宽
    unawaited(
      SystemChrome.setPreferredOrientations(const [
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]),
    );

    unawaited(_prepareAndRun(launcherStrategy));
  }

  static Future<void> _prepareAndRun(
    BaseSampleLauncherStrategy launcherStrategy,
  ) async {
    try {
      await Storage.init().timeout(const Duration(seconds: 5));
    } catch (_) {}

    runApp(
      MyApp(
        launcherStrategy: launcherStrategy,
        route: UIHelper(),
      ),
    );
  }
}
