import 'package:flutter_yyc/mvvm/model/data_bean.dart';

/// 分页 data（文章列表 / 项目列表 / 收藏 / 搜索 / 问答 复用）
class PageBean {
  int? curPage;
  int? offset;
  int? pageCount;
  int? size;
  int? total;
  bool? over;
  List<DataBean>? datas;

  PageBean();

  factory PageBean.fromJson(dynamic json) {
    final map = json is Map<String, dynamic>
        ? json
        : (json is Map ? Map<String, dynamic>.from(json) : null);
    final bean = PageBean();
    if (map == null) return bean;

    bean.curPage = _asInt(map['curPage']);
    bean.offset = _asInt(map['offset']);
    bean.pageCount = _asInt(map['pageCount']);
    bean.size = _asInt(map['size']);
    bean.total = _asInt(map['total']);
    bean.over = map['over'] is bool ? map['over'] as bool : null;
    bean.datas = DataBean.listFrom(map['datas']);
    return bean;
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'curPage': curPage,
      'offset': offset,
      'pageCount': pageCount,
      'size': size,
      'total': total,
      'over': over,
      'datas': datas?.map((e) => e.toJson()).toList(),
    };
  }

  static int? _asInt(dynamic v) {
    if (v is int) return v;
    if (v is num) return v.toInt();
    if (v is String) return int.tryParse(v);
    return null;
  }
}
