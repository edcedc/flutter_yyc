import 'package:common/common/network/dio_client.dart';
import 'package:flutter_yyc/api/api.dart';
import 'package:flutter_yyc/mvvm/base_repo.dart';
import 'package:flutter_yyc/mvvm/model/data_bean.dart';
import 'package:flutter_yyc/mvvm/model/rsp_page_probe.dart';

class LoginRepo extends BaseRepo {
  /// 页面级接口（FutureContainer）：banner → 摘要
  Future<AResponse<RspPageProbe>> pageProbe() {
    return requestOnFuture<RspPageProbe>(
      Api.banner,
      method: Method.get,
      format: (data) {
        final list = DataBean.listFrom(data);
        return RspPageProbe(
          url: Api.banner,
          origin: 'banner count=${list.length}',
        );
      },
    );
  }

  /// 脚手架模拟登录（无真实鉴权接口时用）。
  /// 任意非空账号密码成功；接真接口时改回 [Api.login] 即可。
  Future<AResponse<DataBean>> login({
    required String username,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (username.trim().isEmpty || password.trim().isEmpty) {
      return AResponse(null, code: 400, message: '账号或密码为空');
    }
    final user = DataBean()
      ..id = 1
      ..username = username.trim()
      ..nickname = username.trim();
    return AResponse(user, code: 200, message: 'ok');
  }
}
