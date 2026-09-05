import 'package:common/common/ext/standard.dart';
import 'package:flutter_yyc/config/build_config.dart';
import 'package:flutter_yyc/config/save_key.dart';

class TokenManager {
  TokenManager._();

  static void loadFromStorage() {
    BuildConfig.token = SaveKey.tokenInfo.read ?? '';
  }

  static void persist({required String token, String? userName}) {
    BuildConfig.token = token;
    SaveKey.tokenInfo.save(token);
    if (userName != null) {
      SaveKey.userName.save(userName);
    }
  }

  static void clear() {
    BuildConfig.token = '';
    SaveKey.tokenInfo.save('');
    SaveKey.userName.save('');
  }
}
