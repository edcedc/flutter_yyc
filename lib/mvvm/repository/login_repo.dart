import 'package:common/common/network/dio_client.dart';
import 'package:flutter_yyc/mvvm/model/rsp_login.dart';
import 'package:flutter_yyc/mvvm/model/rsp_page_probe.dart';
import 'package:flutter_yyc/mvvm/base_repo.dart';
import 'package:flutter_yyc/api/api.dart';

class LoginRepo extends BaseRepo {
  /// 页面级接口（配合 FutureContainer，不走全局 GLoading）
  Future<AResponse<RspPageProbe>> pageProbe() {
    return requestOnFuture<RspPageProbe>(
      Api.pageProbe,
      method: Method.get,
      format: (data) => RspPageProbe.fromJson(data),
    );
  }

  /// 登录接口（配合 apiLaunch / showLoading 手动全局加载）
  Future<AResponse<RspLogin>> login({
    required String email,
    required String password,
  }) {
    return requestOnFuture<RspLogin>(
      Api.login,
      method: Method.post,
      params: {
        'email': email,
        'password': password,
      },
      format: (data) => RspLogin.fromJson(
        data is Map<String, dynamic>
            ? data
            : Map<String, dynamic>.from(data as Map),
      ),
    );
  }
}
