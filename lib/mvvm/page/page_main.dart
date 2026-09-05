import 'package:common/base/mvvm/view/base_empty_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_yyc/mvvm/controller/controller_main.dart';
import 'package:flutter_yyc/translation/messages.dart';
import 'package:flutter_yyc/widgets/future_container.dart';
import 'package:get/get.dart';

class PageMain extends BaseEmptyPage<ControllerMain> {
  const PageMain({super.key});

  @override
  Widget buildContent(BuildContext context) {
    return FutureContainer(
      controller: controller.refresher,
      function: controller.loadPage,
      child: (data) => Scaffold(
        body: Center(
          child: GestureDetector(
            onTap: controller.goLogin,
            child: Text(
              Globalization.main.tr,
              style: const TextStyle(fontSize: 20, color: Colors.blue),
            ),
          ),
        ),
      ),
    );
  }
}
