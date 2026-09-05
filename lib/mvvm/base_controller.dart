import 'package:common/base/mvvm/vm/base_view_model.dart';
import 'package:common/common/network/dio_client.dart';
import 'package:common/common/network/status_code.dart';
import 'package:common/common/top.dart';
import 'package:flutter_yyc/api/ui_helper.dart';
import 'package:flutter_yyc/config/save_key.dart';
import 'package:flutter_yyc/config/token_manager.dart';
import 'package:flutter_yyc/utils/log_utils.dart';

class BaseController extends BaseViewModel {
  @override
  bool handleResponseError(
    AResponse response, {
    List<int> breakOn = const [],
  }) {
    LogUtils.e(
      '----- base_controller.handleResponseError(): '
      'code: ${response.code}, message: ${response.message}',
    );

    final isBreak = breakOn.contains(response.code);

    switch (response.code) {
      case clientError:
        showError(response.message);
        break;
      case unauthorized:
      case forbidden:
        handleUnAuthorizedError(response.message);
        showError(response.message);
        break;
      case timeOut:
        showError(response.message);
        break;
      case serverError:
        showError(response.message);
        break;
      default:
        showError(
          (response.message == null ||
                  response.message!.isEmpty ||
                  response.message == 'ok')
              ? 'Request failed'
              : response.message,
        );
        break;
    }
    return isBreak;
  }

  @override
  void handleUnAuthorizedError(String? message) {
    final token = SaveKey.tokenInfo.read ?? '';
    if (token.toString().isNotEmpty) {
      TokenManager.clear();
      UIHelper.startLogin();
    }
  }

  @override
  void showEmpty() {}

  @override
  void showError(String? message) {
    showToast(message);
  }

  @override
  void handleServerError(String? message) {
    LogUtils.e(message ?? '');
  }

  @override
  void onHidden() {}
}
