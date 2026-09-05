
import 'package:common/base/app/base_material_app.dart';
import 'package:common/base/route/a_route.dart';
import 'package:common/common/ext/standard.dart';
import 'package:common/common/widget/loading/g_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_yyc/config/build_config.dart';
import 'package:flutter_yyc/config/save_key.dart';
import 'package:flutter_yyc/strategy/base_sample_launcher_strategy.dart';
import 'package:flutter_yyc/translation/language_helper.dart';
import 'package:flutter_yyc/translation/messages.dart';
import 'package:flutter_yyc/utils/log_utils.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

/// App 根组件：环境配置 + GetMaterialApp（对齐 kaishing_icc MyApplication）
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

  /// 唯一写入 BuildConfig 的地方（启动策略 → 全局环境）
  @override
  void buildConfig(BaseSampleLauncherStrategy launcherStrategy) {
    BuildConfig.envName = launcherStrategy.envName;
    BuildConfig.isDebug = launcherStrategy.isDebug;
    BuildConfig.host = launcherStrategy.host;
    BuildConfig.proxy = launcherStrategy.proxy;
    BuildConfig.proxyPort = launcherStrategy.proxyPort;
    LogUtils.e(
      'my_app buildConfig: env=${BuildConfig.envName}, '
      'host=${BuildConfig.host}, debug=${BuildConfig.isDebug}',
    );
  }

  @override
  Widget build(BuildContext context) {
    // 对齐 kaishing_icc MyApplication：Refresh + ScreenUtil 包 GetMaterialApp
    return RefreshConfiguration(
      footerTriggerDistance: 15,
      dragSpeedRatio: 0.91,
      headerBuilder: () => const MaterialClassicHeader(),
      footerBuilder: () => const ClassicFooter(),
      enableLoadingWhenNoData: false,
      enableRefreshVibrate: false,
      enableLoadMoreVibrate: false,
      shouldFooterFollowWhenNotFull: (state) => false,
      //适配手机屏幕
      child: ScreenUtilInit(
        designSize: const Size(750, 1334),
        builder: (context, child) => super.build(context),
      ),
    );
  }

  @override
  GetMaterialApp buildApp(BuildContext context) => GetMaterialApp(
      // —— kaishing_icc MyApplication ——
      enableLog: true,
      defaultTransition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 150),
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      // 你的翻译
      translations: Messages(),
      // 将会按照此处指定的语言翻译
      locale: LanguageHelper.currentLocale,
      // 将会按照此处指定的语言翻译
      fallbackLocale: const Locale('en', 'US'),
      // —— 本项目 ——
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return GLoading.instance.init(context, child);
      },
      popGesture: false,
      getPages: route.getPages(),
      initialRoute: route.initialRoute,
    );
}
