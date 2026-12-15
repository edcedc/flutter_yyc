import 'package:common/base/mvvm/repo/dio_proxy.dart';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter_yyc/api/api.dart';
import 'package:flutter_yyc/config/build_config.dart';
import 'package:flutter_yyc/http/debug_log_interceptor.dart';
import 'package:flutter_yyc/http/wan_android_interceptor.dart';

/// 工程默认 Dio 代理：host 取自 [Api.host]，不绑死具体业务名
class SampleDioProxy extends DioProxy {
  static SampleDioProxy? _instance;
  static final CookieJar cookieJar = CookieJar();

  factory SampleDioProxy.get() => _instance ??= SampleDioProxy._init();

  SampleDioProxy._init() {
    super.install();
  }

  @override
  String get host => Api.host;

  @override
  set host(String value) {}

  @override
  String get proxy => BuildConfig.proxy;

  @override
  set proxy(String value) => BuildConfig.proxy = value;

  @override
  String get proxyPort => BuildConfig.proxyPort;

  @override
  set proxyPort(String value) => BuildConfig.proxyPort = value;

  @override
  Map<String, dynamic> loadDefaultHeader() => {};

  @override
  List<Interceptor> loadInterceptors() => [
        CookieManager(cookieJar),
        WanAndroidInterceptor(),
        DebugLogInterceptor(),
      ];
}
