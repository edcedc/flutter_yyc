import 'package:common/common/launcher/a_launcher_strategy.dart';

/// 服务于具体项目的启动策略配置
abstract class BaseSampleLauncherStrategy extends BaseLauncherStrategy {
  abstract String proxy;
  abstract String proxyPort;
}
