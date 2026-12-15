import 'package:auto_size_text/auto_size_text.dart';
import 'package:common/base/mvvm/view/base_empty_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_yyc/mvvm/model/rsp_page_probe.dart';
import 'package:flutter_yyc/translation/messages.dart';
import 'package:flutter_yyc/widgets/dropdown_language_widget.dart';
import 'package:flutter_yyc/widgets/future_container.dart';
import 'package:get/get.dart';

import '../../controller/controller_login.dart';

class PageLogin extends BaseEmptyPage<ControllerLogin> {
  const PageLogin({super.key});

  @override
  Widget buildContent(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F3F3),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const DropdownLanguageWidget(),
              const SizedBox(height: 24),
              AutoSizeText(
                Globalization.appName.tr,
                textAlign: TextAlign.center,
                maxLines: 1,
                minFontSize: 16,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              AutoSizeText(
                Globalization.loginSubtitle.tr,
                textAlign: TextAlign.center,
                maxLines: 2,
                minFontSize: 10,
                style: const TextStyle(fontSize: 14, color: Color(0xff888888)),
              ),
              const SizedBox(height: 24),
              Card(
                elevation: 0,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Color(0xffebebeb)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AutoSizeText(
                        Globalization.pageApiLoading.tr,
                        maxLines: 1,
                        minFontSize: 10,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      FutureContainer<RspPageProbe>(
                        function: controller.loadPageProbe,
                        child: (data) => AutoSizeText(
                          '${Globalization.pageApiReady.tr}\n'
                          'url: ${data.url ?? '-'}\n'
                          'origin: ${data.origin ?? '-'}',
                          maxLines: 4,
                          minFontSize: 10,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xff555555),
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Card(
                elevation: 0,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Color(0xffebebeb)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      TextField(
                        controller: controller.usernameController,
                        decoration: InputDecoration(
                          labelText: Globalization.account.tr,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: controller.passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: Globalization.password.tr,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: controller.onLogin,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                          ),
                          child: AutoSizeText(
                            Globalization.loginWithManualLoading.tr,
                            maxLines: 1,
                            minFontSize: 10,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 44,
                        child: OutlinedButton(
                          onPressed: controller.onManualLoadingDemo,
                          child: AutoSizeText(
                            Globalization.manualLoadingDemo.tr,
                            maxLines: 1,
                            minFontSize: 10,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: controller.goMainDirect,
                        child: AutoSizeText(
                          Globalization.skipLogin.tr,
                          maxLines: 1,
                          minFontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              AutoSizeText(
                Globalization.demoApiHint.tr,
                textAlign: TextAlign.center,
                maxLines: 2,
                minFontSize: 8,
                style: const TextStyle(fontSize: 12, color: Color(0xff999999)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
