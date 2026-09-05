import 'package:common/common/ext/standard.dart';
import 'package:flutter_yyc/api/ui_helper.dart';
import 'package:flutter_yyc/config/build_config.dart';
import 'package:flutter_yyc/config/save_key.dart';
import 'package:flutter_yyc/config/token_manager.dart';
import 'package:flutter_yyc/mvvm/base_controller.dart';
import 'package:flutter_yyc/utils/PermissionHelper.dart';
import 'package:flutter_yyc/utils/log_utils.dart';
import 'package:permission_handler/permission_handler.dart';

class ControllerSplash extends BaseController {

  bool _done = false;

  @override
  void onReady() {
    super.onReady();
    _setPermissions();
  }

  Future<void> _setPermissions() async {
    await PermissionHelper.check(
      const [Permission.camera, Permission.photos],
      onSuccess: _goNext,
      onFailed: _retryRequest,
      onOpenSetting: _retryRequest,
    );
  }

  void _retryRequest() {
    if (_done) return;
    Future.delayed(const Duration(milliseconds: 500), _setPermissions);
  }

  void _goNext() {
    if (_done) return;
    _done = true;

    final raw = SaveKey.tokenInfo.read;
    final token = (raw ?? '').toString().trim();
    final valid = token.isNotEmpty;
    LogUtils.e('splash token valid=$valid');

    if (valid) {
      BuildConfig.token = token;
      UIHelper.startMain();
    } else {
      UIHelper.startLogin();
    }
  }
}
