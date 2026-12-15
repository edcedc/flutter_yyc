import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_yyc/mvvm/base_controller.dart';
import 'package:flutter_yyc/mvvm/model/data_bean.dart';
import 'package:flutter_yyc/mvvm/model/page_bean.dart';
import 'package:flutter_yyc/mvvm/repository/wan_android_repo.dart';
import 'package:get/get.dart';

/// 玩 Android API + Bean 示例（对齐 hku）：
///
/// ```
/// Api.path → Repo.requestOnFuture(format: DataBean/PageBean.fromJson)
///         → apiLaunch → Bean
/// ```
///
/// 默认实体统一 [DataBean]；分页用 [PageBean]；外层协议见 [BaseResponseBean]。
class ControllerTestApi extends BaseController {
  final wanAndroidRepo = Get.find<WanAndroidRepo>();

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final searchController = TextEditingController(text: 'Flutter');

  final RxString lastTitle = '尚未请求'.obs;
  final RxString lastResult =
      'Bean：DataBean（默认复用）/ PageBean（分页）/ BaseResponseBean<T>（外层）'
          .obs;

  void _paint(String title, Object? bean) {
    lastTitle.value = title;
    if (bean == null) {
      lastResult.value = '失败：apiLaunch 返回 null';
      return;
    }
    lastResult.value = const JsonEncoder.withIndent('  ').convert(_toJson(bean));
  }

  dynamic _toJson(Object bean) {
    if (bean is DataBean) return bean.toJson();
    if (bean is PageBean) return bean.toJson();
    if (bean is List<DataBean>) {
      return bean.map((e) => e.toJson()).toList();
    }
    return bean.toString();
  }

  void onBanner() async {
    lastTitle.value = '1.2 banner → List<DataBean>';
    lastResult.value = '请求中…';
    final data = await apiLaunch(wanAndroidRepo.banner);
    _paint('1.2 banner → List<DataBean> (${data?.length ?? 0})', data);
  }

  void onArticleList() async {
    lastTitle.value = '1.1 文章 → PageBean';
    lastResult.value = '请求中…';
    final data = await apiLaunch(() => wanAndroidRepo.articleList(page: 0));
    _paint(
      '1.1 文章 → PageBean datas=${data?.datas?.length ?? 0}',
      data,
    );
  }

  void onTopArticle() async {
    lastTitle.value = '1.5 置顶 → List<DataBean>';
    lastResult.value = '请求中…';
    final data = await apiLaunch(wanAndroidRepo.topArticle);
    _paint('1.5 置顶 → List<DataBean>', data);
  }

  void onHotKey() async {
    lastTitle.value = '1.4 热词 → List<DataBean>';
    lastResult.value = '请求中…';
    final data = await apiLaunch(wanAndroidRepo.hotKey);
    _paint('1.4 热词 → List<DataBean>', data);
  }

  void onFriend() async {
    lastTitle.value = '1.3 常用网站 → List<DataBean>';
    lastResult.value = '请求中…';
    final data = await apiLaunch(wanAndroidRepo.friend);
    _paint('1.3 常用网站 → List<DataBean>', data);
  }

  void onTree() async {
    lastTitle.value = '2.1 体系 → List<DataBean>';
    lastResult.value = '请求中…';
    final data = await apiLaunch(wanAndroidRepo.tree);
    _paint('2.1 体系 → List<DataBean>', data);
  }

  void onNavi() async {
    lastTitle.value = '3.1 导航 → List<DataBean>';
    lastResult.value = '请求中…';
    final data = await apiLaunch(wanAndroidRepo.navi);
    _paint('3.1 导航 → List<DataBean>', data);
  }

  void onProjectTree() async {
    lastTitle.value = '4.1 项目分类 → List<DataBean>';
    lastResult.value = '请求中…';
    final data = await apiLaunch(wanAndroidRepo.projectTree);
    _paint('4.1 项目分类 → List<DataBean>', data);
  }

  void onProjectList() async {
    lastTitle.value = '4.2 项目列表 → PageBean';
    lastResult.value = '请求中…';
    final data = await apiLaunch(
      () => wanAndroidRepo.projectList(page: 1, cid: 294),
    );
    _paint('4.2 项目列表 → PageBean', data);
  }

  void onLogin() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();
    if (username.isEmpty || password.isEmpty) {
      lastResult.value = '请先填写玩 Android 账号密码';
      return;
    }
    lastTitle.value = '5.1 登录 → DataBean';
    lastResult.value = '请求中…';
    final data = await apiLaunch(
      () => wanAndroidRepo.login(username: username, password: password),
    );
    _paint('5.1 登录 → DataBean', data);
  }

  void onLogout() async {
    lastTitle.value = '5.3 退出 → DataBean';
    lastResult.value = '请求中…';
    final data = await apiLaunch(wanAndroidRepo.logout);
    _paint('5.3 退出 → DataBean', data);
  }

  void onCollectList() async {
    lastTitle.value = '6.1 收藏 → PageBean';
    lastResult.value = '请求中…';
    final data = await apiLaunch(() => wanAndroidRepo.collectList(page: 0));
    _paint('6.1 收藏 → PageBean', data);
  }

  void onSearch() async {
    final keyword = searchController.text.trim();
    if (keyword.isEmpty) {
      lastResult.value = '请输入搜索关键词';
      return;
    }
    lastTitle.value = '7.1 搜索 → PageBean';
    lastResult.value = '请求中…';
    final data = await apiLaunch(
      () => wanAndroidRepo.search(page: 0, keyword: keyword),
    );
    _paint('7.1 搜索 → PageBean', data);
  }

  void onWenda() async {
    lastTitle.value = '11 问答 → PageBean';
    lastResult.value = '请求中…';
    final data = await apiLaunch(() => wanAndroidRepo.wenda(page: 1));
    _paint('11 问答 → PageBean', data);
  }

  void onWxChapters() async {
    lastTitle.value = '15.1 公众号 → List<DataBean>';
    lastResult.value = '请求中…';
    final data = await apiLaunch(wanAndroidRepo.wxChapters);
    _paint('15.1 公众号 → List<DataBean>', data);
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    searchController.dispose();
    super.onClose();
  }
}
