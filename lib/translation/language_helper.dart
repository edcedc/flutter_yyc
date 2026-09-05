import 'package:common/common/ext/standard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_yyc/config/save_key.dart';
import 'package:get/get.dart';

/// 语言索引与 kaishing_icc 一致：0=简体, 1=繁體, 2=English
class LanguageHelper {
  static const int zhCn = 0;
  static const int zhHk = 1;
  static const int enUs = 2;

  static const List<String> labels = ['简体', '繁體', 'English'];

  static int get savedIndex {
    final raw = SaveKey.languageIndex.read;
    if (raw is int) return raw;
    if (raw is num) return raw.toInt();
    return zhHk; // 默认繁體，与 kaishing_icc 一致
  }

  static Locale localeOf(int index) {
    switch (index) {
      case zhCn:
        return const Locale('zh', 'CN');
      case enUs:
        return const Locale('en', 'US');
      case zhHk:
      default:
        // 与 Messages 的 key "zh_HK" 对齐（同 kaishing_icc）
        return const Locale('zh_HK', 'HK');
    }
  }

  static Locale get currentLocale => localeOf(savedIndex);

  static void applySaved() {
    Get.updateLocale(currentLocale);
  }

  static void switchTo(int index) {
    SaveKey.languageIndex.save(index);
    Get.updateLocale(localeOf(index));
  }
}
