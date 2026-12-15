/// 默认可复用 Bean（对齐 kaishing [DataBean] 思路：多接口共用一个模型）
///
/// 覆盖玩 Android 常见字段：文章 / banner / 体系 / 热词 / 用户等。
/// 某接口用不到的字段保持 null 即可。
class DataBean {
  int? id;
  String? name;
  String? title;
  String? desc;
  String? link;
  String? url;
  String? imagePath;
  String? author;
  String? shareUser;
  String? niceDate;
  String? chapterName;
  String? superChapterName;
  String? envelopePic;
  String? projectLink;
  String? username;
  String? nickname;
  String? email;
  String? icon;
  int? type;
  int? order;
  int? visible;
  int? isVisible;
  int? chapterId;
  int? superChapterId;
  int? courseId;
  int? parentChapterId;
  int? userId;
  int? zan;
  bool? collect;
  bool? fresh;
  bool? admin;

  /// 体系 / 公众号等子节点，元素仍是 [DataBean]（自复用）
  List<DataBean>? children;

  /// 导航下的文章列表
  List<DataBean>? articles;

  /// 未建模字段兜底，便于 Test 页完整展示
  Map<String, dynamic>? raw;

  DataBean();

  factory DataBean.fromJson(dynamic json) {
    final map = _asMap(json);
    if (map == null) return DataBean()..raw = {'value': json};

    final bean = DataBean()..raw = map;
    bean.id = _asInt(map['id']);
    bean.name = map['name']?.toString();
    bean.title = map['title']?.toString();
    bean.desc = map['desc']?.toString();
    bean.link = map['link']?.toString();
    bean.url = map['url']?.toString();
    bean.imagePath = map['imagePath']?.toString();
    bean.author = map['author']?.toString();
    bean.shareUser = map['shareUser']?.toString();
    bean.niceDate = map['niceDate']?.toString();
    bean.chapterName = map['chapterName']?.toString();
    bean.superChapterName = map['superChapterName']?.toString();
    bean.envelopePic = map['envelopePic']?.toString();
    bean.projectLink = map['projectLink']?.toString();
    bean.username = map['username']?.toString();
    bean.nickname = map['nickname']?.toString();
    bean.email = map['email']?.toString();
    bean.icon = map['icon']?.toString();
    bean.type = _asInt(map['type']);
    bean.order = _asInt(map['order']);
    bean.visible = _asInt(map['visible']);
    bean.isVisible = _asInt(map['isVisible']);
    bean.chapterId = _asInt(map['chapterId']);
    bean.superChapterId = _asInt(map['superChapterId']);
    bean.courseId = _asInt(map['courseId']);
    bean.parentChapterId = _asInt(map['parentChapterId']);
    bean.userId = _asInt(map['userId']);
    bean.zan = _asInt(map['zan']);
    bean.collect = map['collect'] is bool ? map['collect'] as bool : null;
    bean.fresh = map['fresh'] is bool ? map['fresh'] as bool : null;
    bean.admin = map['admin'] is bool ? map['admin'] as bool : null;

    final children = map['children'];
    if (children is List) {
      bean.children = children.map(DataBean.fromJson).toList();
    }
    final articles = map['articles'];
    if (articles is List) {
      bean.articles = articles.map(DataBean.fromJson).toList();
    }
    // 导航接口字段名是 articles，cid 当 id
    bean.id ??= _asInt(map['cid']);

    return bean;
  }

  static List<DataBean> listFrom(dynamic json) {
    if (json is! List) return <DataBean>[];
    return json.map(DataBean.fromJson).toList();
  }

  /// 本地会话标记（玩 Android 真鉴权靠 Cookie）
  String get sessionToken => 'wan_${id ?? username ?? 'user'}';

  Map<String, dynamic> toJson() {
    return raw ??
        <String, dynamic>{
          'id': id,
          'name': name,
          'title': title,
          'desc': desc,
          'link': link,
          'url': url,
          'imagePath': imagePath,
          'author': author,
          'username': username,
          'nickname': nickname,
          'children': children?.map((e) => e.toJson()).toList(),
          'articles': articles?.map((e) => e.toJson()).toList(),
        };
  }

  static Map<String, dynamic>? _asMap(dynamic json) {
    if (json is Map<String, dynamic>) return json;
    if (json is Map) return Map<String, dynamic>.from(json);
    return null;
  }

  static int? _asInt(dynamic v) {
    if (v is int) return v;
    if (v is num) return v.toInt();
    if (v is String) return int.tryParse(v);
    return null;
  }
}
