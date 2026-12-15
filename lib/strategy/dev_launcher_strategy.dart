import 'package:flutter_yyc/api/api.dart';

import 'base_sample_launcher_strategy.dart';

/// 启动参数（host 统一取自 [Api.host]）
class DevLauncherStrategy extends BaseSampleLauncherStrategy {
  DevLauncherStrategy() {
    isDebug = true;
  }

  /// common 的 ALauncherStrategy 要求实现；业务侧未使用
  @override
  String get envName => 'dev';

  @override
  String get host => Api.host;

  @override
  String proxy = '';

  @override
  String proxyPort = '8888';
}
