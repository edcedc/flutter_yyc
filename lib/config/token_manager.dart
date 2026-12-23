import 'package:common/common/ext/standard.dart';
import 'package:flutter_yyc/config/build_config.dart';
import 'package:flutter_yyc/config/save_key.dart';

/// 本地登录态封装（SharedPreferences，经 SaveKey.save / .read）
class TokenManager {
  TokenManager._();

  static void loadFromStorage() {
    BuildConfig.token = SaveKey.tokenInfo.read ?? '';
  }

  /// 登录成功：一次写入 token + 账号 + 密码（供启动自动登录）
  static void persistLogin({
    required String token,
    required String username,
    required String password,
  }) {
    BuildConfig.token = token;
    SaveKey.tokenInfo.save(token);
    SaveKey.userName.save(username);
    SaveKey.password.save(password);
  }

  static String get savedUsername =>
      (SaveKey.userName.read ?? '').toString().trim();

  static String get savedPassword =>
      (SaveKey.password.read ?? '').toString().trim();

  static bool get hasCredentials =>
      savedUsername.isNotEmpty && savedPassword.isNotEmpty;

  /// 仅清 token（保留账号密码，方便回填 / 自动登录）
  static void clearSession() {
    BuildConfig.token = '';
    SaveKey.tokenInfo.save('');
  }

  /// 退出：清 token + 账号密码
  static void clear() {
    clearSession();
    SaveKey.userName.save('');
    SaveKey.password.save('');
  }

  /// 退出登录：清 token + 密码，保留账号便于回填
  static void logoutKeepAccount() {
    clearSession();
    SaveKey.password.save('');
  }
}
