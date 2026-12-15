import 'package:common/base/mvvm/view/base_empty_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_yyc/mvvm/controller/controller_splash.dart';

class PageSplash extends BaseEmptyPage<ControllerSplash> {
  const PageSplash({super.key});

  @override
  Widget buildContent(BuildContext context) {
    // 触达 controller，保证 GetX onReady 执行
    // ignore: unnecessary_statements
    controller;
    return Scaffold(
      body: SizedBox.expand(
        child: Image.asset(
          'assets/images/splash.png',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
