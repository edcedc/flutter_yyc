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

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  bool _loginInFlight = false;

  @override
  void onReady() {
    super.onReady();
    final savedUser = TokenManager.savedUsername;
    if (savedUser.isNotEmpty) {
      usernameController.text = savedUser;
    }
    final savedPwd = TokenManager.savedPassword;
    if (savedPwd.isNotEmpty) {
      passwordController.text = savedPwd;
    }
  }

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

  void goMainDirect() {
    UIHelper.startMain(delay: Duration.zero);
  }

  void onLogin() async {
    if (_loginInFlight) return;
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();
    if (username.isEmpty || password.isEmpty) {
      showToast(Globalization.emailPasswordEmpty.tr);
      return;
    }

    _loginInFlight = true;
    try {
      final user = await apiLaunch(
        () => loginRepo.login(username: username, password: password),
        enableLoading: true,
      );
      if (user != null) {
        TokenManager.persistLogin(
          token: user.sessionToken,
          username: user.username ?? username,
          password: password,
        );
        showToast(Globalization.loginSuccess.tr);
        UIHelper.startMain();
      }
    } finally {
      _loginInFlight = false;
    }
  }

  void onManualLoadingDemo() async {
    showLoading();
    await Future<void>.delayed(const Duration(seconds: 2));
    dismiss();
    showToast(Globalization.manualLoadingClosed.tr);
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
