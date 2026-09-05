import 'package:common/base/mvvm/view/base_empty_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_yyc/src/controller/controller_main.dart';
import 'package:flutter_yyc/translation/messages.dart';
import 'package:get/get.dart';

class PageMain extends BaseEmptyPage<ControllerMain> {
  const PageMain({super.key});

  @override
  Widget buildContent(BuildContext context) {
    return Scaffold(
      body: Center(child: Text(Globalization.main.tr)),
    );
  }
}
