import 'package:flutter/material.dart';
import 'package:flutter_yyc/api/ui_helper.dart';
import 'package:flutter_yyc/mvvm/base_title_page.dart';
import 'package:flutter_yyc/mvvm/controller/controller_demo_list.dart';
import 'package:flutter_yyc/widgets/refresh_list_view.dart';
import 'package:get/get.dart';

/// 示例页：继承 [BaseTitlePage] + 首屏 Loading + 下拉刷新 / 上拉加载
class PageDemoList extends BaseTitlePage<ControllerDemoList> {
  const PageDemoList({super.key});

  @override
  String get title => '列表示例';

  @override
  bool get showBack => false;

  @override
  List<Widget>? buildActions(BuildContext context) => [
        TextButton(
          onPressed: () => UIHelper.startTest(delay: Duration.zero),
          child: const Text('API'),
        ),
      ];

  @override
  Widget buildBodyContent(BuildContext context) {
    return Obx(() {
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
    });
  }
}
