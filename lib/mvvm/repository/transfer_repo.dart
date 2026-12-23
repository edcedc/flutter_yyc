import 'dart:io';
import 'dart:typed_data';

import 'package:common/common/network/dio_client.dart';
import 'package:flutter_yyc/api/api.dart';
import 'package:flutter_yyc/mvvm/base_repo.dart';
import 'package:flutter_yyc/utils/log_utils.dart';

/// 上传 / 下载 Demo（带进度回调）
///
/// 玩 Android 开放 API 无文件上传；此处用 httpbin 演示
/// [ApiRepository.uploadFile] / [download] + ProgressListener。
class TransferRepo extends BaseRepo {
  /// 上传内存字节（multipart）
  Future<AResponse<dynamic>> uploadBytes({
    required List<int> bytes,
    String filename = 'demo.bin',
    void Function(int sent, int total)? onProgress,
  }) {
    return uploadFileBytes(
      url: Api.demoUpload,
      formDataKey: 'file',
      byteData: ByteData.sublistView(Uint8List.fromList(bytes)),
      filename: filename,
      body: {'from': 'flutter_yyc'},
      format: (data) => data,
      progressListener: (sent, total) {
        _logProgress('upload', sent, total);
        onProgress?.call(sent, total);
      },
    );
  }

  /// 上传本地文件
  Future<AResponse<dynamic>> uploadPath({
    required String filePath,
    void Function(int sent, int total)? onProgress,
  }) {
    return uploadFile(
      url: Api.demoUpload,
      formDataKey: 'file',
      filePath: filePath,
      format: (data) => data,
      progressListener: (sent, total) {
        _logProgress('upload', sent, total);
        onProgress?.call(sent, total);
      },
    );
  }

  /// 下载到 [savePath]
  Future<dynamic> downloadDemo({
    required String savePath,
    void Function(int received, int total)? onProgress,
  }) {
    return download(
      Api.demoDownload,
      savePath: savePath,
      progressListener: (count, total) {
        _logProgress('download', count, total);
        onProgress?.call(count, total);
      },
    );
  }

  /// 生成临时小文件再上传（脚手架一键 Demo）
  Future<AResponse<dynamic>> uploadTempFile({
    void Function(int sent, int total)? onProgress,
  }) async {
    final file = File(
      '${Directory.systemTemp.path}/flutter_yyc_upload_demo.bin',
    );
    // ~120KB，进度回调更明显
    final payload = List<int>.generate(120 * 1024, (i) => i % 256);
    await file.writeAsBytes(payload, flush: true);
    LogUtils.e('upload temp file → ${file.path} (${payload.length} bytes)');
    return uploadPath(filePath: file.path, onProgress: onProgress);
  }

  int _lastBucket = -1;

  void _logProgress(String tag, int count, int total) {
    if (total <= 0) {
      LogUtils.e('$tag progress count=$count total=?');
      return;
    }
    final pct = count * 100 / total;
    final bucket = (pct / 5).floor(); // 每约 5% 打一条
    if (bucket == _lastBucket && count < total) return;
    _lastBucket = bucket;
    LogUtils.e(
      '$tag progress ${pct.toStringAsFixed(1)}% ($count/$total)',
    );
    if (count >= total) _lastBucket = -1;
  }
}
