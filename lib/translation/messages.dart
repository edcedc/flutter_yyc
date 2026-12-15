import 'package:get/get.dart';

/// 文案 key（与 kaishing_icc 相同：用中文常量作 map key）
class Globalization {
  static const String english = 'English';
  static const String chinaCn = '简体';
  static const String chinaHk = '繁體';

  static const String appName = 'flutter_yyc';
  static const String loginSubtitle = 'MVVM 登录示例';
  static const String login = '登录';
  static const String account = 'account';
  static const String password = 'password';
  static const String email = 'Email';
  static const String confirm = '确认';
  static const String success = '成功';
  static const String cancel = '取消';
  static const String retry = '点我重试';
  static const String loading = '正在加载中...';
  static const String loading1 = '加载中';
  static const String noData = '暂无数据';
  static const String errorPage = '页面加载异常';
  static const String pleaseLoginAgain = '请重新登录';
  static const String main = 'Main';

  static const String pageApiLoading = '页面接口加载（FutureContainer）';
  static const String pageApiReady = '页面接口就绪';
  static const String loginWithManualLoading = '登录（手动全局 Loading）';
  static const String manualLoadingDemo = '仅演示手动 showLoading 2s';
  static const String demoApiHint = '玩 Android：需在 wanandroid.com 注册账号';
  static const String emailPasswordEmpty = '请输入用户名和密码';
  static const String loginSuccess = '登录成功';
  static const String pageLoadFailed = '页面数据加载失败';
  static const String manualLoadingClosed = '手动 Loading 已关闭';
  static const String skipLogin = '跳过登录，直接进主页';
}

class Messages extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': {
          Globalization.appName: 'flutter_yyc',
          Globalization.loginSubtitle: 'MVVM Login Demo',
          Globalization.login: 'Login',
          Globalization.account: 'Account',
          Globalization.password: 'Password',
          Globalization.email: 'Email',
          Globalization.confirm: 'Confirm',
          Globalization.success: 'Success',
          Globalization.cancel: 'Cancel',
          Globalization.retry: 'Tap to retry',
          Globalization.loading: 'Loading...',
          Globalization.loading1: 'Loading',
          Globalization.noData: 'No Data',
          Globalization.errorPage: 'Page loading exception',
          Globalization.pleaseLoginAgain: 'Please login again',
          Globalization.main: 'Main',
          Globalization.pageApiLoading: 'Page API Loading (FutureContainer)',
          Globalization.pageApiReady: 'Page API ready',
          Globalization.loginWithManualLoading: 'Login (manual global Loading)',
          Globalization.manualLoadingDemo: 'Demo manual showLoading 2s',
          Globalization.demoApiHint:
              'WanAndroid: register at wanandroid.com first',
          Globalization.emailPasswordEmpty: 'Please enter username and password',
          Globalization.loginSuccess: 'Login successful',
          Globalization.pageLoadFailed: 'Failed to load page data',
          Globalization.manualLoadingClosed: 'Manual Loading dismissed',
          Globalization.skipLogin: 'Skip login, go to main',
        },
        'zh_CN': {
          Globalization.appName: 'flutter_yyc',
          Globalization.loginSubtitle: 'MVVM 登录示例',
          Globalization.login: '登录',
          Globalization.account: '账号',
          Globalization.password: '密码',
          Globalization.email: '邮箱',
          Globalization.confirm: '确认',
          Globalization.success: '成功',
          Globalization.cancel: '取消',
          Globalization.retry: '点我重试',
          Globalization.loading: '正在加载中...',
          Globalization.loading1: '加载中',
          Globalization.noData: '暂无数据',
          Globalization.errorPage: '页面加载异常',
          Globalization.pleaseLoginAgain: '请重新登录',
          Globalization.main: '主页',
          Globalization.pageApiLoading: '页面接口加载（FutureContainer）',
          Globalization.pageApiReady: '页面接口就绪',
          Globalization.loginWithManualLoading: '登录（手动全局 Loading）',
          Globalization.manualLoadingDemo: '仅演示手动 showLoading 2s',
          Globalization.demoApiHint: '玩 Android：需在 wanandroid.com 注册账号',
          Globalization.emailPasswordEmpty: '请输入用户名和密码',
          Globalization.loginSuccess: '登录成功',
          Globalization.pageLoadFailed: '页面数据加载失败',
          Globalization.manualLoadingClosed: '手动 Loading 已关闭',
          Globalization.skipLogin: '跳过登录，直接进主页',
        },
        'zh_HK': {
          Globalization.appName: 'flutter_yyc',
          Globalization.loginSubtitle: 'MVVM 登入示例',
          Globalization.login: '登入',
          Globalization.account: '帳號',
          Globalization.password: '密碼',
          Globalization.email: '電郵',
          Globalization.confirm: '確認',
          Globalization.success: '成功',
          Globalization.cancel: '取消',
          Globalization.retry: '點我重試',
          Globalization.loading: '正在加載中...',
          Globalization.loading1: '加載中',
          Globalization.noData: '暫無數據',
          Globalization.errorPage: '頁面加載異常',
          Globalization.pleaseLoginAgain: '請重新登入',
          Globalization.main: '主頁',
          Globalization.pageApiLoading: '頁面接口加載（FutureContainer）',
          Globalization.pageApiReady: '頁面接口就緒',
          Globalization.loginWithManualLoading: '登入（手動全局 Loading）',
          Globalization.manualLoadingDemo: '僅演示手動 showLoading 2s',
          Globalization.demoApiHint: '玩 Android：需在 wanandroid.com 註冊帳號',
          Globalization.emailPasswordEmpty: '請輸入用戶名和密碼',
          Globalization.loginSuccess: '登入成功',
          Globalization.pageLoadFailed: '頁面數據加載失敗',
          Globalization.manualLoadingClosed: '手動 Loading 已關閉',
          Globalization.skipLogin: '跳過登入，直接進主頁',
        },
      };
}
