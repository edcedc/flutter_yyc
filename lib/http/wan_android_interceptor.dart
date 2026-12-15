import 'dart:convert';

import 'package:dio/dio.dart';

/// 把玩 Android 的 `{errorCode,errorMsg,data}` 转成 common 认识的 `{code,msg,result}`
///
/// - errorCode == 0 → code 200
/// - errorCode == -1001 → code 401（登录失效）
/// - 其它非 0 → 原样写入 code，apiLaunch 会走错误处理
class WanAndroidInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final raw = response.data;
    Map<String, dynamic>? map;

    if (raw is String && raw.isNotEmpty) {
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        map = Map<String, dynamic>.from(decoded);
      }
    } else if (raw is Map) {
      map = Map<String, dynamic>.from(raw);
    }

    if (map != null && map.containsKey('errorCode')) {
      final errorCode = map['errorCode'];
      final remapped = <String, dynamic>{
        'code': _mapCode(errorCode),
        'msg': map['errorMsg'] ?? '',
        'result': map['data'],
      };
      response.data = raw is String ? jsonEncode(remapped) : remapped;
    }

    handler.next(response);
  }

  int _mapCode(dynamic errorCode) {
    if (errorCode == 0) return 200;
    if (errorCode == -1001) return 401;
    if (errorCode is int) return errorCode;
    if (errorCode is num) return errorCode.toInt();
    return -1;
  }
}
