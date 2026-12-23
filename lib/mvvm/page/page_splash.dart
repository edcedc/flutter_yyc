import 'package:common/base/mvvm/view/base_empty_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_yyc/mvvm/controller/controller_splash.dart';

/// Flutter 启动页：展示图与原生闪屏一致（assets/images/splash.png）。
/// 权限处理 → 有 token 进主页，否则登录页（见 [ControllerSplash]）。
class PageSplash extends BaseEmptyPage<ControllerSplash> {
  const PageSplash({super.key});

  @override
  Widget buildContent(BuildContext context) {
    // 触达 controller，保证 GetX onReady 执行
    // ignore: unnecessary_statements
    controller;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox.expand(
        child: Image.asset(
          'assets/images/splash.png',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
