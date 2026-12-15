import 'package:flutter_yyc/mvvm/base_controller.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

/// 演示列表：首屏标题下 Loading 1s → 本地数据；支持下拉刷新 / 上拉加载
class ControllerDemoList extends BaseController {
  final RefreshController refreshController = RefreshController();

  /// 0 加载中 1 成功 2 空 3 失败
  final RxInt loadState = 0.obs;
  final RxList<String> items = <String>[].obs;

  static const int _pageSize = 15;
  static const int _maxPage = 3;
  int _page = 1;

  @override
  void onReady() {
    super.onReady();
    loadFirst();
  }

  /// 进入页面：标题栏下方全局刷新 1 秒
  Future<void> loadFirst() async {
    loadState.value = 0;
    _page = 1;
    await Future<void>.delayed(const Duration(seconds: 1));
    items.assignAll(_mockPage(_page));
    loadState.value = items.isEmpty ? 2 : 1;
  }

  Future<void> onRefresh() async {
    _page = 1;
    await Future<void>.delayed(const Duration(milliseconds: 800));
    items.assignAll(_mockPage(_page));
    refreshController.refreshCompleted();
    refreshController.resetNoData();
    loadState.value = items.isEmpty ? 2 : 1;
  }

  Future<void> onLoadMore() async {
    if (_page >= _maxPage) {
      refreshController.loadNoData();
      return;
    }
    await Future<void>.delayed(const Duration(milliseconds: 800));
    _page++;
    items.addAll(_mockPage(_page));
    if (_page >= _maxPage) {
      refreshController.loadNoData();
    } else {
      refreshController.loadComplete();
    }
  }

  List<String> _mockPage(int page) {
    final start = (page - 1) * _pageSize + 1;
    return List<String>.generate(
      _pageSize,
      (i) => '本地模拟数据 #${start + i}',
    );
  }

  @override
  void onClose() {
    refreshController.dispose();
    super.onClose();
  }
}
