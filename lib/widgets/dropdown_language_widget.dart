import 'package:flutter/material.dart';
import 'package:flutter_yyc/translation/language_helper.dart';

/// 语言切换下拉（对齐 kaishing_icc DropdownLanguageWeight）
class DropdownLanguageWidget extends StatefulWidget {
  const DropdownLanguageWidget({super.key});

  @override
  State<DropdownLanguageWidget> createState() => _DropdownLanguageWidgetState();
}

class _DropdownLanguageWidgetState extends State<DropdownLanguageWidget> {
  late int _languageIndex;

  @override
  void initState() {
    super.initState();
    _languageIndex = LanguageHelper.savedIndex;
  }

  @override
  Widget build(BuildContext context) {
    final labels = LanguageHelper.labels;
    return SizedBox(
      width: double.maxFinite,
      height: 40,
      child: DropdownButtonFormField<String>(
        key: ValueKey(_languageIndex),
        isExpanded: true,
        iconSize: 20,
        decoration: const InputDecoration(
          contentPadding: EdgeInsets.only(left: 5, right: 5),
          border: OutlineInputBorder(gapPadding: 1),
          labelText: '',
        ),
        initialValue: labels[_languageIndex.clamp(0, labels.length - 1)],
        onChanged: (value) {
          if (value == null) return;
          final index = labels.indexOf(value);
          setState(() => _languageIndex = index);
          LanguageHelper.switchTo(index);
        },
        items: labels
            .map(
              (text) => DropdownMenuItem(
                value: text,
                child: Center(
                  child: Text(text, style: const TextStyle(fontSize: 15)),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
