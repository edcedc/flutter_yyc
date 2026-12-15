import 'package:common/common/network/dio_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter_yyc/api/api.dart';
import 'package:flutter_yyc/mvvm/base_repo.dart';
import 'package:flutter_yyc/mvvm/model/data_bean.dart';
import 'package:flutter_yyc/mvvm/model/page_bean.dart';

/// 玩 Android Repo
///
/// `format` 收到的是拦截器解包后的 `data` 字段；
/// 外层 `{errorCode,errorMsg,data}` 见 [BaseResponseBean]（与 kaishing 同思路）。
/// 业务实体默认复用 [DataBean]；分页复用 [PageBean]。
class WanAndroidRepo extends BaseRepo {
  /// 1.2 banner → List\<DataBean\>
  Future<AResponse<List<DataBean>>> banner() {
    return requestOnFuture(
      Api.banner,
      method: Method.get,
      format: DataBean.listFrom,
    );
  }

  /// 1.1 首页文章
  Future<AResponse<PageBean>> articleList({int page = 0}) {
    return requestOnFuture(
      Api.articleList(page),
      method: Method.get,
      format: PageBean.fromJson,
    );
  }

  /// 1.5 置顶文章
  Future<AResponse<List<DataBean>>> topArticle() {
    return requestOnFuture(
      Api.topArticle,
      method: Method.get,
      format: DataBean.listFrom,
    );
  }

  /// 1.4 热词
  Future<AResponse<List<DataBean>>> hotKey() {
    return requestOnFuture(
      Api.hotKey,
      method: Method.get,
      format: DataBean.listFrom,
    );
  }

  /// 1.3 常用网站
  Future<AResponse<List<DataBean>>> friend() {
    return requestOnFuture(
      Api.friend,
      method: Method.get,
      format: DataBean.listFrom,
    );
  }

  /// 2.1 体系（含 children，仍是 DataBean）
  Future<AResponse<List<DataBean>>> tree() {
    return requestOnFuture(
      Api.tree,
      method: Method.get,
      format: DataBean.listFrom,
    );
  }

  /// 3.1 导航（articles 挂在 DataBean.articles）
  Future<AResponse<List<DataBean>>> navi() {
    return requestOnFuture(
      Api.navi,
      method: Method.get,
      format: DataBean.listFrom,
    );
  }

  /// 4.1 项目分类
  Future<AResponse<List<DataBean>>> projectTree() {
    return requestOnFuture(
      Api.projectTree,
      method: Method.get,
      format: DataBean.listFrom,
    );
  }

  /// 4.2 项目列表
  Future<AResponse<PageBean>> projectList({
    int page = 1,
    int cid = 294,
  }) {
    return requestOnFuture(
      Api.projectList(page),
      method: Method.get,
      params: {'cid': cid},
      format: PageBean.fromJson,
    );
  }

  /// 5.1 登录 → 单个 DataBean（用户）
  Future<AResponse<DataBean>> login({
    required String username,
    required String password,
  }) {
    return requestOnFuture(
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

  /// 5.3 退出（data 常为 null）
  Future<AResponse<DataBean>> logout() {
    return requestOnFuture(
      Api.logout,
      method: Method.get,
      format: (data) => data == null ? DataBean() : DataBean.fromJson(data),
    );
  }

  /// 6.1 收藏列表
  Future<AResponse<PageBean>> collectList({int page = 0}) {
    return requestOnFuture(
      Api.collectList(page),
      method: Method.get,
      format: PageBean.fromJson,
    );
  }

  /// 7.1 搜索
  Future<AResponse<PageBean>> search({
    int page = 0,
    required String keyword,
  }) {
    return requestOnFuture(
      Api.search(page),
      method: Method.post,
      options: Options(contentType: Headers.formUrlEncodedContentType),
      params: {'k': keyword},
      format: PageBean.fromJson,
    );
  }

  /// 11 问答
  Future<AResponse<PageBean>> wenda({int page = 1}) {
    return requestOnFuture(
      Api.wenda(page),
      method: Method.get,
      format: PageBean.fromJson,
    );
  }

  /// 15.1 公众号列表
  Future<AResponse<List<DataBean>>> wxChapters() {
    return requestOnFuture(
      Api.wxChapters,
      method: Method.get,
      format: DataBean.listFrom,
    );
  }
}
