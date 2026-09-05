import 'base_sample_launcher_strategy.dart';

/// Dev 开发环境启动参数
/// 演示接口：https://httpbin.org （无需鉴权，稳定返回 200）
class DevLauncherStrategy extends BaseSampleLauncherStrategy {
  @override
  String get envName => 'dev';

  @override
  String get host => 'https://httpbin.org/';

  @override
  String proxy = '';

  @override
  String proxyPort = '8888';
}
