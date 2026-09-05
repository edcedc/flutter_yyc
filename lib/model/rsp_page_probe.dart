class RspPageProbe {
  RspPageProbe({this.url, this.origin});

  final String? url;
  final String? origin;

  factory RspPageProbe.fromJson(dynamic json) {
    if (json is Map<String, dynamic>) {
      return RspPageProbe(
        url: json['url'] as String?,
        origin: json['origin'] as String?,
      );
    }
    return RspPageProbe();
  }
}
