import 'package:common/base/mvvm/repo/api_repository.dart';
import 'package:common/base/mvvm/repo/dio_proxy.dart';
import 'package:flutter_yyc/http/sample_dio_proxy.dart';

/// 业务层 BaseRepo：默认走工程 [SampleDioProxy]（host = [Api.host]）
/// 若某 Repo 要换通道，自行 override [proxy]。
class BaseRepo extends ApiRepository {
  @override
  DioProxy get proxy => SampleDioProxy.get();

  @override
  set proxy(DioProxy value) {}
}
