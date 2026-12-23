import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_yyc/mvvm/base_controller.dart';
import 'package:flutter_yyc/mvvm/model/data_bean.dart';
import 'package:flutter_yyc/mvvm/model/page_bean.dart';
import 'package:flutter_yyc/mvvm/repository/transfer_repo.dart';
import 'package:flutter_yyc/mvvm/repository/wan_android_repo.dart';
import 'package:flutter_yyc/utils/log_utils.dart';
import 'package:get/get.dart';

/// 玩 Android API + 请求类型 Demo（GET / POST / Upload / Download）
class ControllerTestApi extends BaseController {
  final wanAndroidRepo = Get.find<WanAndroidRepo>();
  final transferRepo = Get.find<TransferRepo>();

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final searchController = TextEditingController(text: 'Flutter');

  final RxString lastTitle = '尚未请求'.obs;
  final RxString lastResult = '点上方按钮：GET / POST / 上传 / 下载'.obs;

  /// 0~1；上传下载时驱动进度条
  final RxDouble progress = 0.0.obs;
  final RxBool transferring = false.obs;
  final RxString progressLabel = ''.obs;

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
    if (bean is Map) return bean;
    return bean.toString();
  }

  void _setProgress(int count, int total, String tag) {
    if (total <= 0) {
      progress.value = 0;
      progressLabel.value = '$tag …';
      return;
    }
    final p = count / total;
    progress.value = p.clamp(0.0, 1.0);
    progressLabel.value =
        '$tag ${(p * 100).toStringAsFixed(1)}%  ($count / $total)';
  }

  // ── 请求类型：GET ──

  void onBanner() async {
    lastTitle.value = 'GET · 1.2 banner → List<DataBean>';
    lastResult.value = '请求中…';
    final data = await apiLaunch(wanAndroidRepo.banner);
    _paint('GET · 1.2 banner (${data?.length ?? 0})', data);
  }

  void onArticleList() async {
    lastTitle.value = 'GET · 1.1 文章 → PageBean';
    lastResult.value = '请求中…';
    final data = await apiLaunch(() => wanAndroidRepo.articleList(page: 0));
    _paint('GET · 1.1 文章 datas=${data?.datas?.length ?? 0}', data);
  }

  void onTopArticle() async {
    lastTitle.value = 'GET · 1.5 置顶';
    lastResult.value = '请求中…';
    final data = await apiLaunch(wanAndroidRepo.topArticle);
    _paint('GET · 1.5 置顶', data);
  }

  void onHotKey() async {
    lastTitle.value = 'GET · 1.4 热词';
    lastResult.value = '请求中…';
    final data = await apiLaunch(wanAndroidRepo.hotKey);
    _paint('GET · 1.4 热词', data);
  }

  void onFriend() async {
    lastTitle.value = 'GET · 1.3 常用网站';
    lastResult.value = '请求中…';
    final data = await apiLaunch(wanAndroidRepo.friend);
    _paint('GET · 1.3 常用网站', data);
  }

  void onTree() async {
    lastTitle.value = 'GET · 2.1 体系';
    lastResult.value = '请求中…';
    final data = await apiLaunch(wanAndroidRepo.tree);
    _paint('GET · 2.1 体系', data);
  }

  void onNavi() async {
    lastTitle.value = 'GET · 3.1 导航';
    lastResult.value = '请求中…';
    final data = await apiLaunch(wanAndroidRepo.navi);
    _paint('GET · 3.1 导航', data);
  }

  void onProjectTree() async {
    lastTitle.value = 'GET · 4.1 项目分类';
    lastResult.value = '请求中…';
    final data = await apiLaunch(wanAndroidRepo.projectTree);
    _paint('GET · 4.1 项目分类', data);
  }

  void onProjectList() async {
    lastTitle.value = 'GET · 4.2 项目列表';
    lastResult.value = '请求中…';
    final data = await apiLaunch(
      () => wanAndroidRepo.projectList(page: 1, cid: 294),
    );
    _paint('GET · 4.2 项目列表', data);
  }

  void onCollectList() async {
    lastTitle.value = 'GET · 6.1 收藏（需 Cookie）';
    lastResult.value = '请求中…';
    final data = await apiLaunch(() => wanAndroidRepo.collectList(page: 0));
    _paint('GET · 6.1 收藏', data);
  }

  void onWenda() async {
    lastTitle.value = 'GET · 11 问答';
    lastResult.value = '请求中…';
    final data = await apiLaunch(() => wanAndroidRepo.wenda(page: 1));
    _paint('GET · 11 问答', data);
  }

  void onWxChapters() async {
    lastTitle.value = 'GET · 15.1 公众号';
    lastResult.value = '请求中…';
    final data = await apiLaunch(wanAndroidRepo.wxChapters);
    _paint('GET · 15.1 公众号', data);
  }

  void onLogout() async {
    lastTitle.value = 'GET · 5.3 退出';
    lastResult.value = '请求中…';
    final data = await apiLaunch(wanAndroidRepo.logout);
    _paint('GET · 5.3 退出', data);
  }

  // ── 请求类型：POST form ──

  void onLogin() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();
    if (username.isEmpty || password.isEmpty) {
      lastResult.value = '请先填写玩 Android 账号密码';
      return;
    }
    lastTitle.value = 'POST form · 5.1 登录 → DataBean';
    lastResult.value = '请求中…';
    final data = await apiLaunch(
      () => wanAndroidRepo.login(username: username, password: password),
    );
    _paint('POST form · 5.1 登录', data);
  }

  void onSearch() async {
    final keyword = searchController.text.trim();
    if (keyword.isEmpty) {
      lastResult.value = '请输入搜索关键词';
      return;
    }
    lastTitle.value = 'POST form · 7.1 搜索 → PageBean';
    lastResult.value = '请求中…';
    final data = await apiLaunch(
      () => wanAndroidRepo.search(page: 0, keyword: keyword),
    );
    _paint('POST form · 7.1 搜索', data);
  }

  // ── 请求类型：Upload ──

  void onUploadBytes() async {
    if (transferring.value) return;
    transferring.value = true;
    progress.value = 0;
    progressLabel.value = 'upload 0%';
    lastTitle.value = 'UPLOAD · bytes → httpbin';
    lastResult.value = '上传中…（Log 见控制台 progress）';
    try {
      final bytes = List<int>.generate(80 * 1024, (i) => i % 256);
      LogUtils.e('upload bytes start ${bytes.length}');
      final data = await apiLaunch(
        () => transferRepo.uploadBytes(
          bytes: bytes,
          filename: 'demo_bytes.bin',
          onProgress: (s, t) => _setProgress(s, t, 'upload'),
        ),
        enableLoading: false,
      );
      _paint('UPLOAD · bytes 完成', data);
    } finally {
      transferring.value = false;
    }
  }

  void onUploadFile() async {
    if (transferring.value) return;
    transferring.value = true;
    progress.value = 0;
    progressLabel.value = 'upload 0%';
    lastTitle.value = 'UPLOAD · file → httpbin';
    lastResult.value = '上传中…（临时文件 + Log 进度）';
    try {
      final data = await apiLaunch(
        () => transferRepo.uploadTempFile(
          onProgress: (s, t) => _setProgress(s, t, 'upload'),
        ),
        enableLoading: false,
      );
      _paint('UPLOAD · file 完成', data);
    } finally {
      transferring.value = false;
    }
  }

  // ── 请求类型：Download ──

  void onDownload() async {
    if (transferring.value) return;
    transferring.value = true;
    progress.value = 0;
    progressLabel.value = 'download 0%';
    lastTitle.value = 'DOWNLOAD · httpbin bytes';
    lastResult.value = '下载中…（Log 见控制台 progress）';
    final savePath =
        '${Directory.systemTemp.path}/flutter_yyc_download_demo.bin';
    try {
      LogUtils.e('download start → $savePath');
      await transferRepo.downloadDemo(
        savePath: savePath,
        onProgress: (c, t) => _setProgress(c, t, 'download'),
      );
      final file = File(savePath);
      final size = await file.exists() ? await file.length() : 0;
      progress.value = 1;
      progressLabel.value = 'download 100%';
      lastTitle.value = 'DOWNLOAD · 完成';
      lastResult.value = '已保存：$savePath\n大小：$size bytes';
      LogUtils.e('download done size=$size path=$savePath');
    } catch (e) {
      lastTitle.value = 'DOWNLOAD · 失败';
      lastResult.value = e.toString();
      LogUtils.e('download error: $e');
    } finally {
      transferring.value = false;
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    searchController.dispose();
    super.onClose();
  }
}
