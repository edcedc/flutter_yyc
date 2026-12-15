import 'package:common/common/ext/standard.dart';
import 'package:flutter_yyc/api/ui_helper.dart';
import 'package:flutter_yyc/config/build_config.dart';
import 'package:flutter_yyc/config/save_key.dart';
import 'package:flutter_yyc/mvvm/base_controller.dart';
import 'package:flutter_yyc/utils/permission_helper.dart';
import 'package:flutter_yyc/utils/log_utils.dart';
import 'package:permission_handler/permission_handler.dart';

class ControllerSplash extends BaseController {
  bool _done = false;
  int _softDenyRetries = 0;
  static const int _maxSoftDenyRetries = 2;
  bool _openedSettings = false;

  @override
  void onReady() {
    super.onReady();
    _setPermissions();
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

  /// 普通拒绝：有限次重试，超出后继续启动，避免卡死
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

  /// 永久拒绝：打开系统设置一次，然后继续启动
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

    // 开发期：启动进 API Test，不走 login/main
    final raw = SaveKey.tokenInfo.read;
    final token = (raw ?? '').toString().trim();
    if (token.isNotEmpty) {
      BuildConfig.token = token;
    }
    LogUtils.e('splash → test api page (skip login)');
    UIHelper.startTest();
  }
}
