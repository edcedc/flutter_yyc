import 'package:common/base/mvvm/view/base_empty_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_yyc/api/api.dart';
import 'package:flutter_yyc/api/ui_helper.dart';
import 'package:flutter_yyc/mvvm/controller/controller_test_api.dart';
import 'package:flutter_yyc/widgets/app_title_bar.dart';
import 'package:get/get.dart';

/// 玩 Android + 请求类型调试页
/// 文档：https://www.wanandroid.com/blog/show/2
class PageTestApi extends BaseEmptyPage<ControllerTestApi> {
  const PageTestApi({super.key});

  @override
  AppBar? buildAppBar() {
    return AppTitleBar(
      title: '玩 Android API',
      showBack: true,
      actions: [
        Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ],
    );
  }

  @override
  Widget? buildDrawer(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.black87),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  '玩 Android API',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.list_alt),
              title: const Text('列表示例'),
              onTap: () {
                Navigator.of(context).pop();
                UIHelper.startDemoList(delay: Duration.zero);
              },
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text('登录'),
              onTap: () {
                Navigator.of(context).pop();
                UIHelper.startLogin(delay: Duration.zero);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget buildContent(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F3F3),
      appBar: buildAppBar(),
      drawer: buildDrawer(context),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Text(
              '基址（玩 Android）：${Api.host}\n'
              '请求类型：GET / POST form / Upload / Download\n'
              '上传下载进度：下方进度条 + LogUtils（控制台）\n'
              '上传目标：${Api.demoUpload}（玩 Android 无公开上传，用 httpbin Demo）',
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xff666666),
                height: 1.4,
              ),
            ),
          ),
          Obx(() {
            if (!controller.transferring.value &&
                controller.progress.value <= 0) {
              return const SizedBox.shrink();
            }
            return Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.progressLabel.value,
                    style: const TextStyle(fontSize: 12, color: Color(0xff333333)),
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: controller.progress.value <= 0
                          ? null
                          : controller.progress.value,
                      minHeight: 8,
                      backgroundColor: const Color(0xffE8E8E8),
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            );
          }),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _section('请求类型 · 各保留代表', [
                  _btn('GET · 1.2 banner', controller.onBanner),
                  _btn('GET 分页 · 1.1 文章列表', controller.onArticleList),
                  _btn('POST form · 7.1 搜索', controller.onSearch),
                  TextField(
                    controller: controller.searchController,
                    decoration: const InputDecoration(
                      labelText: '搜索关键词 k',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _btn('UPLOAD bytes · 进度条+Log', controller.onUploadBytes),
                  _btn('UPLOAD file · 进度条+Log', controller.onUploadFile),
                  _btn('DOWNLOAD · 进度条+Log', controller.onDownload),
                ]),
                _section('玩 Android · GET 其余', [
                  _btn('1.5 置顶文章', controller.onTopArticle),
                  _btn('1.4 搜索热词', controller.onHotKey),
                  _btn('1.3 常用网站', controller.onFriend),
                  _btn('2.1 体系 tree', controller.onTree),
                  _btn('3.1 导航 navi', controller.onNavi),
                  _btn('4.1 项目分类', controller.onProjectTree),
                  _btn('4.2 项目列表 cid=294', controller.onProjectList),
                  _btn('11 问答', controller.onWenda),
                  _btn('15.1 公众号列表', controller.onWxChapters),
                ]),
                _section('玩 Android · 登录 Cookie', [
                  TextField(
                    controller: controller.usernameController,
                    decoration: const InputDecoration(
                      labelText: 'username',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: controller.passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'password',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _btn('POST · 5.1 登录', controller.onLogin),
                  _btn('GET · 5.3 退出', controller.onLogout),
                  _btn('GET · 6.1 收藏列表', controller.onCollectList),
                ]),
                const SizedBox(height: 8),
                Obx(() {
                  return Card(
                    elevation: 0,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(color: Color(0xffebebeb)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            controller.lastTitle.value,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 8),
                          SelectableText(
                            controller.lastResult.value,
                            style: const TextStyle(
                              fontSize: 12,
                              fontFamily: 'monospace',
                              height: 1.35,
                              color: Color(0xff333333),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(String title, List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xff888888),
            ),
          ),
          const SizedBox(height: 8),
          ...children.map(
            (w) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: w,
            ),
          ),
        ],
      ),
    );
  }

  Widget _btn(String label, VoidCallback onTap) {
    return SizedBox(
      height: 44,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        child: Text(label),
      ),
    );
  }
}
