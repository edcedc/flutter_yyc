import 'package:flutter_yyc/api/ui_helper.dart';
import 'package:flutter_yyc/mvvm/base_controller.dart';
import 'package:flutter_yyc/widgets/future_container.dart';

/// 对齐 AssignmentListPage：refresher 放 Controller，Page 只负责绑定
class ControllerMain extends BaseController {

  final FutureContainerController refresher = FutureContainerController();

  Future<bool> loadPage() async {
    await Future<void>.delayed(const Duration(seconds: 2));
    return true;
  }

  void goLogin() {
    UIHelper.startLogin(delay: Duration.zero);
  }
}
