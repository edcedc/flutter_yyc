/// 策略模式启动后，全局存放环境变量
class BuildConfig {
  static String envName = '';
  static bool isDebug = false;
  static String host = '';
  static String proxy = '';
  static String proxyPort = '';

  /// api 访问令牌
  static String token = '';
}
