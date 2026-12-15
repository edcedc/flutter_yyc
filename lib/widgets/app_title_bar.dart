import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

/// 全局可复用 TitleBar（对齐 kaishing createAppBar / common BaseAppBarPage）
class AppTitleBar extends StatelessWidget implements PreferredSizeWidget {
  const AppTitleBar({
    super.key,
    required this.title,
    this.showBack = true,
    this.actions,
    this.backgroundColor = Colors.white,
    this.foregroundColor = const Color(0xFF111827),
    this.centerTitle = true,
    this.elevation = 0.5,
    this.onBack,
  });

  final String title;
  final bool showBack;
  final List<Widget>? actions;
  final Color backgroundColor;
  final Color foregroundColor;
  final bool centerTitle;
  final double elevation;
  final VoidCallback? onBack;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: foregroundColor,
        ),
      ),
      centerTitle: centerTitle,
      elevation: elevation,
      scrolledUnderElevation: elevation,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      surfaceTintColor: Colors.transparent,
      systemOverlayStyle: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      leading: showBack
          ? IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, size: 20),
              onPressed: onBack ??
                  () {
                    if (Navigator.of(context).canPop()) {
                      Get.back();
                    }
                  },
            )
          : null,
      automaticallyImplyLeading: showBack,
      actions: actions,
    );
  }
}
