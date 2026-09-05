/// 登录响应（对齐 hku-aioso-app-v2 bean 写法；Demo 用 httpbin 时从 json 字段取邮箱）
class RspLogin {
  String? token;
  String? email;

  RspLogin({this.token, this.email});

  RspLogin.fromJson(Map<String, dynamic> json) {
    // httpbin /post：请求体在 json 字段里
    final Map<String, dynamic> body =
        json['json'] is Map ? Map<String, dynamic>.from(json['json'] as Map) : json;

    if (body['email'] is String) {
      email = body['email'] as String;
    }
    if (body['token'] is String) {
      token = body['token'] as String;
    } else if (email != null) {
      token = 'demo_token_${email.hashCode}';
    } else {
      token = 'demo_token';
    }
  }

  static List<RspLogin> fromList(List<Map<String, dynamic>> list) {
    return list.map(RspLogin.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'token': token,
      'email': email,
    };
  }
}
