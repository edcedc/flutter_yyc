import 'package:common/base/mvvm/view/base_empty_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_yyc/widgets/app_title_bar.dart';

/// 带全局 TitleBar 的页面基类（对齐 kaishing BaseStatelessWidget + createAppBar）
///
/// 子类只需：
/// - [title] 标题文案
/// - [buildBodyContent] 标题下方内容
/// 可选：[showBack] / [buildActions] / [pageBackground]
abstract class BaseTitlePage<C> extends BaseEmptyPage<C> {
  const BaseTitlePage({super.key});

  /// 标题文字
  String get title;

  /// 是否显示返回
  bool get showBack => true;

  /// 页面背景
  Color get pageBackground => const Color(0xffF3F3F3);

  /// 右侧按钮
  List<Widget>? buildActions(BuildContext context) => null;

  /// 自定义 TitleBar（默认 [AppTitleBar]）
  PreferredSizeWidget buildTitleBar(BuildContext context) {
    return AppTitleBar(
      title: title,
      showBack: showBack,
      actions: buildActions(context),
    );
  }

  /// 标题栏下方主体
  Widget buildBodyContent(BuildContext context);

  @override
  AppBar? buildAppBar() {
    // 实际挂载在 Scaffold.appBar；此处满足 BaseView 抽象
    return null;
  }

  @override
  Widget buildContent(BuildContext context) {
    return Scaffold(
      backgroundColor: pageBackground,
      appBar: buildTitleBar(context),
      body: buildBodyContent(context),
    );
  }
}
