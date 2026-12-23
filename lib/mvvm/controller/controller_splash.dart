import 'package:flutter_yyc/api/ui_helper.dart';
import 'package:flutter_yyc/mvvm/base_controller.dart';
import 'package:flutter_yyc/utils/log_utils.dart';
import 'package:flutter_yyc/utils/permission_helper.dart';
import 'package:permission_handler/permission_handler.dart';

/// 启动决策：画 splash → 权限 → PageTestApi（开发期）
class ControllerSplash extends BaseController {
  bool _done = false;
  int _softDenyRetries = 0;
  static const int _maxSoftDenyRetries = 2;
  bool _openedSettings = false;

  @override
  void onReady() {
    super.onReady();
    Future.delayed(const Duration(milliseconds: 400), _setPermissions);
  }

  Future<void> _setPermissions() async {
    if (_done) return;
    await PermissionHelper.check(
      const [Permission.camera, Permission.photos],
      onSuccess: _goNext,
      onFailed: _onSoftDenied,
      onOpenSetting: _onPermanentDenied,
    );
  }

  void _onSoftDenied() {
    if (_done) return;
    if (_softDenyRetries < _maxSoftDenyRetries) {
      _softDenyRetries++;
      Future.delayed(const Duration(milliseconds: 500), _setPermissions);
      return;
    }
    LogUtils.e('splash permission soft-denied, continue without grant');
    _goNext();
  }

  void _onPermanentDenied() {
    if (_done) return;
    if (!_openedSettings) {
      _openedSettings = true;
      LogUtils.e('splash permission permanently denied, open settings');
      openAppSettings();
    }
    Future.delayed(const Duration(milliseconds: 800), _goNext);
  }

  void _goNext() {
    if (_done) return;
    _done = true;
    LogUtils.e('splash → PageTestApi');
    UIHelper.startTest(delay: Duration.zero);
  }
}
