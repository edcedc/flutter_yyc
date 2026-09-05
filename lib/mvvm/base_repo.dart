import 'package:common/base/mvvm/repo/api_repository.dart';
import 'package:common/base/mvvm/repo/dio_proxy.dart';
import 'package:flutter_yyc/http/sample_dio_proxy.dart';

/// 业务层 BaseRepo
class BaseRepo extends ApiRepository {
  @override
  DioProxy proxy = SampleDioProxy.get();
}
