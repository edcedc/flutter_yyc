import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

/// 下拉刷新 + 上拉加载（对齐 kaishing RefreshWidget）
/// header 使用 [MaterialClassicHeader]：Material 原生圆形进度
class RefreshListView extends StatelessWidget {
  const RefreshListView({
    super.key,
    required this.controller,
    required this.child,
    this.enablePullDown = true,
    this.enablePullUp = true,
    this.onRefresh,
    this.onLoading,
  });

  final RefreshController controller;
  final Widget child;
  final bool enablePullDown;
  final bool enablePullUp;
  final VoidCallback? onRefresh;
  final VoidCallback? onLoading;

  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
      controller: controller,
      enablePullDown: enablePullDown,
      enablePullUp: enablePullUp,
      onRefresh: onRefresh,
      onLoading: onLoading,
      header: const MaterialClassicHeader(
        color: Colors.black87,
        backgroundColor: Colors.white,
      ),
      footer: const ClassicFooter(
        loadingText: '正在加载...',
        idleText: '上拉加载更多',
        canLoadingText: '松手加载更多',
        failedText: '加载失败，点击重试',
        noDataText: '—— 没有更多了 ——',
        textStyle: TextStyle(color: Color(0xFF666666), fontSize: 13),
      ),
      child: child,
    );
  }
}
