import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionHelper {
  static bool _busy = false;

  /// 检查并申请权限。
  /// [onFailed]：用户点「拒绝」时回调（可再次弹窗申请）。
  /// [onOpenSetting]：永久拒绝 / 受限时回调（需去系统设置）。
  static Future<void> check(
    List<Permission> permissionList, {
    required VoidCallback onSuccess,
    required VoidCallback onFailed,
    required VoidCallback onOpenSetting,
  }) async {
    if (_busy) return;
    _busy = true;
    try {
      final needRequest = <Permission>[];
      for (final permission in permissionList) {
        final status = await permission.status;
        if (status.isGranted || status.isLimited) continue;
        needRequest.add(permission);
      }

      if (needRequest.isEmpty) {
        onSuccess();
        return;
      }

      final statuses = await needRequest.request();
      var hasPermanent = false;
      var hasDenied = false;
      for (final status in statuses.values) {
        if (status.isGranted || status.isLimited) continue;
        if (status.isPermanentlyDenied || status.isRestricted) {
          hasPermanent = true;
        } else {
          hasDenied = true;
        }
      }

      if (!hasPermanent && !hasDenied) {
        onSuccess();
      } else if (hasDenied && !hasPermanent) {
        // 普通拒绝：继续由外部再次申请
        onFailed();
      } else {
        // 永久拒绝 / 受限：只能去设置
        onOpenSetting();
      }
    } finally {
      _busy = false;
    }
  }
}
