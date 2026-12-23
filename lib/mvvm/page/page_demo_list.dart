import 'package:common/base/mvvm/view/base_empty_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_yyc/api/ui_helper.dart';
import 'package:flutter_yyc/mvvm/controller/controller_demo_list.dart';
import 'package:flutter_yyc/widgets/app_title_bar.dart';
import 'package:flutter_yyc/widgets/refresh_list_view.dart';
import 'package:get/get.dart';

/// 示例页：BaseEmptyPage 的 buildAppBar / buildDrawer + 下拉刷新
class PageDemoList extends BaseEmptyPage<ControllerDemoList> {
  const PageDemoList({super.key});

  @override
  AppBar? buildAppBar() {
    return AppTitleBar(
      title: '列表示例',
      showBack: false,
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
                  'flutter_yyc',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.api_outlined),
              title: const Text('玩 Android API'),
              onTap: () {
                Navigator.of(context).pop();
                UIHelper.startTest(delay: Duration.zero);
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
      body: Obx(() {
        final state = controller.loadState.value;
        if (state == 0) {
          return const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(color: Colors.black87),
                SizedBox(height: 12),
                Text(
                  '加载中…',
                  style: TextStyle(color: Color(0xff666666), fontSize: 13),
                ),
              ],
            ),
          );
        }
        if (state == 2) {
          return Center(
            child: TextButton(
              onPressed: controller.loadFirst,
              child: const Text('暂无数据，点击重试'),
            ),
          );
        }
        if (state == 3) {
          return Center(
            child: TextButton(
              onPressed: controller.loadFirst,
              child: const Text('加载失败，点击重试'),
            ),
          );
        }

        return RefreshListView(
          controller: controller.refreshController,
          onRefresh: controller.onRefresh,
          onLoading: controller.onLoadMore,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: controller.items.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final text = controller.items[index];
              return ListTile(
                tileColor: Colors.white,
                leading: CircleAvatar(
                  backgroundColor: Colors.black87,
                  foregroundColor: Colors.white,
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
                title: Text(text),
                subtitle: const Text('下拉刷新 · 上拉加载（本地模拟）'),
              );
            },
          ),
        );
      }),
    );
  }
}
