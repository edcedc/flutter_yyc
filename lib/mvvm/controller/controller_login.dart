import 'package:common/common/top.dart';
import 'package:flutter/material.dart';
import 'package:flutter_yyc/api/ui_helper.dart';
import 'package:flutter_yyc/config/token_manager.dart';
import 'package:flutter_yyc/mvvm/model/rsp_page_probe.dart';
import 'package:flutter_yyc/mvvm/base_controller.dart';
import 'package:flutter_yyc/mvvm/repository/login_repo.dart';
import 'package:flutter_yyc/translation/messages.dart';
import 'package:get/get.dart';

class ControllerLogin extends BaseController {
  final loginRepo = Get.find<LoginRepo>();

  final emailController = TextEditingController(
    text: 'demo@yyc.com',
  );
  final passwordController = TextEditingController(
    text: '123456',
  );

  bool _loginInFlight = false;

  /// 页面接口加载：给 FutureContainer 用，关闭全局 loading
  Future<RspPageProbe> loadPageProbe() async {
    final response = await apiLaunch(
      loginRepo.pageProbe,
      enableLoading: false,
    );
    if (response == null) {
      throw Exception(Globalization.pageLoadFailed.tr);
    }
    return response;
  }

  /// 不调接口、不 Loading，直接进主页
  void goMainDirect() {
    UIHelper.startMain(delay: Duration.zero);
  }

  /// 手动加载：apiLaunch 默认 enableLoading=true → GLoading / EasyLoading
  void onLogin() async {
    if (_loginInFlight) return;
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    if (email.isEmpty || password.isEmpty) {
      showToast(Globalization.emailPasswordEmpty.tr);
      return;
    }

    _loginInFlight = true;
    try {
      final response = await apiLaunch(
        () => loginRepo.login(email: email, password: password),
        enableLoading: true,
      );
      if (response != null && (response.token?.isNotEmpty ?? false)) {
        TokenManager.persist(token: response.token!, userName: email);
        showToast(Globalization.loginSuccess.tr);
        UIHelper.startMain();
      }
    } finally {
      _loginInFlight = false;
    }
  }

  /// 纯手动 showLoading / dismiss 演示（不走 apiLaunch）
  void onManualLoadingDemo() async {
    showLoading();
    await Future<void>.delayed(const Duration(seconds: 2));
    dismiss();
    showToast(Globalization.manualLoadingClosed.tr);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
