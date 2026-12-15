/// 通用外层响应（对齐 kaishing [BaseResponseBean] / 玩 Android 协议）
///
/// 原始 JSON：
/// ```json
/// { "data": ..., "errorCode": 0, "errorMsg": "" }
/// ```
///
/// 可复用：`BaseResponseBean<DataBean>`、`BaseResponseBean<List<DataBean>>`、
/// `BaseResponseBean<PageBean>` 等。
class BaseResponseBean<T> {
  int? errorCode;
  String? errorMsg;
  T? data;

  BaseResponseBean({this.errorCode, this.errorMsg, this.data});

  bool get isSuccess => errorCode == 0;

  /// [fromJsonT]：把 `data` 字段转成具体 Bean；data 为 null 时可不传
  factory BaseResponseBean.fromJson(
    dynamic json,
    T? Function(dynamic json)? fromJsonT,
  ) {
    final map = _asMap(json) ?? <String, dynamic>{};
    final bean = BaseResponseBean<T>(
      errorCode: _asInt(map['errorCode']),
      errorMsg: map['errorMsg']?.toString() ?? '',
    );
    final raw = map['data'];
    if (raw == null || fromJsonT == null) {
      bean.data = null;
    } else {
      bean.data = fromJsonT(raw);
    }
    return bean;
  }

  Map<String, dynamic> toJson([Object? Function(T value)? toJsonT]) {
    return <String, dynamic>{
      'errorCode': errorCode,
      'errorMsg': errorMsg,
      'data': data == null
          ? null
          : (toJsonT != null ? toJsonT(data as T) : data),
    };
  }

  static Map<String, dynamic>? _asMap(dynamic json) {
    if (json is Map<String, dynamic>) return json;
    if (json is Map) return Map<String, dynamic>.from(json);
    return null;
  }

  static int? _asInt(dynamic v) {
    if (v is int) return v;
    if (v is num) return v.toInt();
    if (v is String) return int.tryParse(v);
    return null;
  }
}
