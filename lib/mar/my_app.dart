import 'package:common/base/app/base_material_app.dart';
import 'package:common/base/route/a_route.dart';
import 'package:common/common/ext/standard.dart';
import 'package:common/common/widget/loading/g_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_yyc/config/build_config.dart';
import 'package:flutter_yyc/config/save_key.dart';
import 'package:flutter_yyc/config/screen_adapt.dart';
import 'package:flutter_yyc/strategy/base_sample_launcher_strategy.dart';
import 'package:flutter_yyc/translation/language_helper.dart';
import 'package:flutter_yyc/translation/messages.dart';
import 'package:flutter_yyc/utils/log_utils.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

/// App 根组件：ScreenUtil 适配 + 环境配置 + GetMaterialApp
/// 冷启动走 UIHelper.initialRoute=/splash
// ignore: must_be_immutable
class MyApp extends BaseMaterialApp<BaseSampleLauncherStrategy> {
  MyApp({
    super.key,
    required BaseSampleLauncherStrategy launcherStrategy,
    required ARoute route,
  }) : super(launcherStrategy, route);

  @override
  void init() {
    super.init();
    BuildConfig.token = SaveKey.tokenInfo.read ?? '';
    LogUtils.e('check login token empty: ${BuildConfig.token.isEmpty}');
  }

  @override
  void buildConfig(BaseSampleLauncherStrategy launcherStrategy) {
    BuildConfig.isDebug = launcherStrategy.isDebug;
    BuildConfig.proxy = launcherStrategy.proxy;
    BuildConfig.proxyPort = launcherStrategy.proxyPort;
  }

  /// 必须包在 [GetMaterialApp] 外，页面里才能用 `.w` / `.h` / `.sp`
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: ScreenAdapt.designSize,
      minTextAdapt: ScreenAdapt.minTextAdapt,
      splitScreenMode: ScreenAdapt.splitScreenMode,
      builder: (context, child) => buildApp(context),
    );
  }

  @override
  GetMaterialApp buildApp(BuildContext context) => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        builder: (context, child) {
          child = GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: child ?? const SizedBox.shrink(),
          );
          child = RefreshConfiguration(
            headerBuilder: () => const MaterialClassicHeader(),
            footerBuilder: () => const ClassicFooter(),
            child: child,
          );
          return GLoading.instance.init(context, child);
        },
        popGesture: false,
        getPages: route.getPages(),
        initialRoute: route.initialRoute,
        translations: Messages(),
        locale: LanguageHelper.currentLocale,
        fallbackLocale: const Locale('zh', 'CN'),
        defaultTransition: Transition.rightToLeftWithFade,
      );
}
