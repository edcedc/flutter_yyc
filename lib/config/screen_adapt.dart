import 'package:flutter/material.dart';

/// 屏幕适配设计稿尺寸（flutter_screenutil）
///
/// 默认按常见手机稿 **375 × 812**（逻辑像素）。
/// 若 UI 稿是 360/390/750 宽，只改这里即可。
class ScreenAdapt {
  ScreenAdapt._();

  static const Size designSize = Size(375, 812);

  /// 最小文字缩放（避免极端小屏字过小）
  static const bool minTextAdapt = true;

  /// 分屏 / 折叠屏时重新计算
  static const bool splitScreenMode = true;
}
