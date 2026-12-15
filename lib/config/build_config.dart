/// 启动后全局运行时状态（debug / 代理 / token）
/// 接口基址与 path 见 [Api]，不在这里重复存 host。
class BuildConfig {
  static bool isDebug = false;
  static String proxy = '';
  static String proxyPort = '';

  /// api 访问令牌
  static String token = '';
}
