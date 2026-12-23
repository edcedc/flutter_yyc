import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

/// 全局可复用 TitleBar，直接继承 [AppBar]，可挂到 [BaseEmptyPage.buildAppBar]
class AppTitleBar extends AppBar {
  AppTitleBar({
    super.key,
    required String title,
    bool showBack = true,
    super.actions,
    Color backgroundColor = Colors.white,
    Color foregroundColor = const Color(0xFF111827),
    bool centerTitle = true,
    double elevation = 0.5,
    VoidCallback? onBack,
  }) : super(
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
                        if (Get.key.currentState?.canPop() ?? false) {
                          Get.back();
                        }
                      },
                )
              : null,
          automaticallyImplyLeading: showBack,
        );
}
