/// 统一存放 api 基址与路由
/// 玩 Android 文档：https://www.wanandroid.com/blog/show/2
class Api {
  static const String host = 'https://wanandroid.com/';

  /// 1.2 首页 banner
  static const String banner = 'banner/json';

  /// 1.1 首页文章列表（page 从 0 开始）
  static String articleList(int page) => 'article/list/$page/json';

  /// 1.5 置顶文章
  static const String topArticle = 'article/top/json';

  /// 1.4 搜索热词
  static const String hotKey = 'hotkey/json';

  /// 1.3 常用网站
  static const String friend = 'friend/json';

  /// 2.1 体系
  static const String tree = 'tree/json';

  /// 3.1 导航
  static const String navi = 'navi/json';

  /// 4.1 项目分类
  static const String projectTree = 'project/tree/json';

  /// 4.2 项目列表（page 从 1 开始；cid 走 query）
  static String projectList(int page) => 'project/list/$page/json';

  /// 5.1 登录（POST form：username / password）
  static const String login = 'user/login';

  /// 5.3 退出
  static const String logout = 'user/logout/json';

  /// 6.1 收藏列表（需登录 Cookie）
  static String collectList(int page) => 'lg/collect/list/$page/json';

  /// 7.1 搜索（POST：k）
  static String search(int page) => 'article/query/$page/json';

  /// 11 问答（page 从 1 开始）
  static String wenda(int page) => 'wenda/list/$page/json';

  /// 15.1 公众号列表
  static const String wxChapters = 'wxarticle/chapters/json';

  // ── 传输 Demo（玩 Android 无公开上传接口；用 httpbin 演示进度）──
  /// 上传目标（POST multipart）
  static const String demoUpload = 'https://httpbin.org/post';

  /// 下载目标（约 200KB，便于看进度）
  static const String demoDownload = 'https://httpbin.org/bytes/204800';
}
