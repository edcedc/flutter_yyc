import 'package:common/common/network/dio_client.dart';
import 'package:dio/dio.dart';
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

  /// 玩 Android 登录 → 复用 [DataBean]
  Future<AResponse<DataBean>> login({
    required String username,
    required String password,
  }) {
    return requestOnFuture<DataBean>(
      Api.login,
      method: Method.post,
      options: Options(contentType: Headers.formUrlEncodedContentType),
      params: {
        'username': username,
        'password': password,
      },
      format: DataBean.fromJson,
    );
  }
}
