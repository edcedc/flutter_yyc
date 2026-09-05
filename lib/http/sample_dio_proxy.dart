import 'package:common/base/mvvm/repo/dio_proxy.dart';
import 'package:dio/dio.dart';
import 'package:flutter_yyc/config/build_config.dart';

/// Dio 代理：注入 host / 代理 / header / 拦截器
class SampleDioProxy extends DioProxy {
  static SampleDioProxy? _instance;

  factory SampleDioProxy.get() => _getInstance();

  static SampleDioProxy _getInstance() {
    return _instance ??= SampleDioProxy._init();
  }

  SampleDioProxy._init() {
    super.install();
  }

  @override
  String get host => BuildConfig.host;

  @override
  set host(String value) => BuildConfig.host = value;

  @override
  String get proxy => BuildConfig.proxy;

  @override
  set proxy(String value) => BuildConfig.proxy = value;

  @override
  String get proxyPort => BuildConfig.proxyPort;

  @override
  set proxyPort(String value) => BuildConfig.proxyPort = value;

  @override
  Map<String, dynamic> loadDefaultHeader() => {
        if (BuildConfig.token.isNotEmpty)
          'Authorization': 'Bearer ${BuildConfig.token}',
      };

  @override
  List<Interceptor> loadInterceptors() => [];
}
