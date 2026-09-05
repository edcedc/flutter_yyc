import 'package:logger/logger.dart';

/// 对齐 kaishing_icc：统一用 e 级别打印
class LogUtils {
  LogUtils._();
  factory LogUtils() => LogUtils._();

  static void e(String message) {
    final logger = Logger(
      printer: PrettyPrinter(
        methodCount: 2,
        errorMethodCount: 8,
        lineLength: 120,
        colors: true,
        printEmojis: true,
        dateTimeFormat: DateTimeFormat.none,
      ),
      filter: MyLogerFilter(),
    );
    logger.e(message);
  }
}

class MyLogerFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    return true;
  }
}
