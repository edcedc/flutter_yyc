import 'package:common/base/mvvm/view/base_empty_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_yyc/api/api.dart';
import 'package:flutter_yyc/api/ui_helper.dart';
import 'package:flutter_yyc/mvvm/controller/controller_test_api.dart';
import 'package:get/get.dart';

/// 玩 Android 接口调试页
/// 文档：https://www.wanandroid.com/blog/show/2
class PageTestApi extends BaseEmptyPage<ControllerTestApi> {
  const PageTestApi({super.key});

  @override
  Widget buildContent(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F3F3),
      appBar: AppBar(
        title: const Text('玩 Android API'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0.5,
        actions: [
          TextButton(
            onPressed: () => UIHelper.startLogin(delay: Duration.zero),
            child: const Text('App登录页'),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Text(
              '基址：${Api.host}\n'
              'Bean：BaseResponseBean<T> 外层 + DataBean 默认复用 + PageBean 分页\n'
              '调用：apiLaunch(repo.xxx) → Bean；登录 Cookie 在内存',
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xff666666),
                height: 1.4,
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _section('1. 首页', [
                  _btn('1.2 banner', controller.onBanner),
                  _btn('1.1 首页文章列表', controller.onArticleList),
                  _btn('1.5 置顶文章', controller.onTopArticle),
                  _btn('1.4 搜索热词', controller.onHotKey),
                  _btn('1.3 常用网站', controller.onFriend),
                ]),
                _section('2~4. 体系 / 导航 / 项目', [
                  _btn('2.1 体系 tree', controller.onTree),
                  _btn('3.1 导航 navi', controller.onNavi),
                  _btn('4.1 项目分类', controller.onProjectTree),
                  _btn('4.2 项目列表 cid=294', controller.onProjectList),
                ]),
                _section('5~6. 登录 / 收藏（需账号）', [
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
                  _btn('5.1 登录', controller.onLogin),
                  _btn('5.3 退出', controller.onLogout),
                  _btn('6.1 收藏列表', controller.onCollectList),
                ]),
                _section('7 / 11 / 15', [
                  TextField(
                    controller: controller.searchController,
                    decoration: const InputDecoration(
                      labelText: '搜索关键词 k',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _btn('7.1 搜索', controller.onSearch),
                  _btn('11 问答', controller.onWenda),
                  _btn('15.1 公众号列表', controller.onWxChapters),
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
