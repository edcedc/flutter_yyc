import 'package:dio/dio.dart';
import 'package:flutter_yyc/config/build_config.dart';
import 'package:flutter_yyc/utils/log_utils.dart';

/// 仅在 Debug / 非 Prod 时补充业务侧请求日志（common 已有 LogInterceptor）
class DebugLogInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (BuildConfig.isDebug) {
      LogUtils.e(
        'HTTP → ${options.method} ${options.uri}',
      );
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (BuildConfig.isDebug) {
      LogUtils.e(
        'HTTP ✕ ${err.requestOptions.method} ${err.requestOptions.uri} '
        '→ ${err.type} ${err.message}',
      );
    }
    handler.next(err);
  }
}
