import 'package:flutter/material.dart';
import 'package:flutter_yyc/translation/messages.dart';
import 'package:get/get.dart';

/// 页面级加载容器（接口加载态嵌在页面内，不弹全局 EasyLoading）
class FutureContainerController {
  VoidCallback? _refresh;
  bool? forceRefresh;

  void refresh({bool forceRefresh = false}) {
    this.forceRefresh = forceRefresh;
    _refresh?.call();
  }

  void _bind(VoidCallback refresh) {
    _refresh = refresh;
  }

  void _unbind() {
    _refresh = null;
  }
}

class FutureContainer<T> extends StatefulWidget {
  final Future<T> Function() function;
  final FutureContainerController? controller;
  final Widget Function(T data) child;

  const FutureContainer({
    super.key,
    required this.function,
    this.controller,
    required this.child,
  });

  @override
  State<FutureContainer<T>> createState() => _FutureContainerState<T>();
}

class _FutureContainerState<T> extends State<FutureContainer<T>> {
  late Future<T> _future;
  T? data;

  @override
  void initState() {
    super.initState();
    _future = widget.function();
    widget.controller?._bind(_refresh);
  }

  void _refresh() {
    if (!mounted) return;
    setState(() {
      _future = widget.function();
    });
  }

  @override
  void didUpdateWidget(covariant FutureContainer<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller?._unbind();
      widget.controller?._bind(_refresh);
    }
  }

  @override
  void dispose() {
    widget.controller?._unbind();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          if (data == null) {
            // 对齐 hku FutureContainer：白底 + 居中转圈（由父级约束决定是否整页）
            return Container(
              padding: const EdgeInsets.all(24),
              color: Colors.white,
              child: const Center(child: CircularProgressIndicator()),
            );
          } else if (widget.controller?.forceRefresh == false) {
            return widget.child(data as T);
          } else {
            return Container(
              padding: const EdgeInsets.all(24),
              color: Colors.white,
              child: const Center(child: CircularProgressIndicator()),
            );
          }
        } else if (snapshot.hasError) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${snapshot.error}',
                  style: const TextStyle(color: Colors.black87, fontSize: 14),
                ),
                const SizedBox(height: 16),
                MaterialButton(
                  onPressed: _refresh,
                  color: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    Globalization.retry.tr,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          );
        } else if (snapshot.hasData) {
          data = snapshot.data;
          return widget.child(snapshot.data as T);
        } else {
          return Center(child: Text(Globalization.noData.tr));
        }
      },
    );
  }
}
