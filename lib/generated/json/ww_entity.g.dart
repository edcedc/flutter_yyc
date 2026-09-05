import 'package:flutter_yyc/generated/json/base/json_convert_content.dart';
import 'package:flutter_yyc/generated/json/base/ww_entity.dart';

WwEntity $WwEntityFromJson(Map<String, dynamic> json) {
  final WwEntity wwEntity = WwEntity();
  final List<WwCalendars>? calendars = (json['calendars'] as List<dynamic>?)
      ?.map(
          (e) => jsonConvert.convert<WwCalendars>(e) as WwCalendars)
      .toList();
  if (calendars != null) {
    wwEntity.calendars = calendars;
  }
  final WwPagination? pagination = jsonConvert.convert<WwPagination>(
      json['pagination']);
  if (pagination != null) {
    wwEntity.pagination = pagination;
  }
  return wwEntity;
}

Map<String, dynamic> $WwEntityToJson(WwEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['calendars'] = entity.calendars?.map((v) => v.toJson()).toList();
  data['pagination'] = entity.pagination?.toJson();
  return data;
}

extension WwEntityExtension on WwEntity {
  WwEntity copyWith({
    List<WwCalendars>? calendars,
    WwPagination? pagination,
  }) {
    return WwEntity()
      ..calendars = calendars ?? this.calendars
      ..pagination = pagination ?? this.pagination;
  }
}

WwCalendars $WwCalendarsFromJson(Map<String, dynamic> json) {
  final WwCalendars wwCalendars = WwCalendars();
  final String? id = jsonConvert.convert<String>(json['id']);
  if (id != null) {
    wwCalendars.id = id;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    wwCalendars.name = name;
  }
  final String? color = jsonConvert.convert<String>(json['color']);
  if (color != null) {
    wwCalendars.color = color;
  }
  final String? hexColor = jsonConvert.convert<String>(json['hex_color']);
  if (hexColor != null) {
    wwCalendars.hexColor = hexColor;
  }
  final bool? isDefaultCalendar = jsonConvert.convert<bool>(
      json['is_default_calendar']);
  if (isDefaultCalendar != null) {
    wwCalendars.isDefaultCalendar = isDefaultCalendar;
  }
  final dynamic changeKey = json['change_key'];
  if (changeKey != null) {
    wwCalendars.changeKey = changeKey;
  }
  final bool? canShare = jsonConvert.convert<bool>(json['can_share']);
  if (canShare != null) {
    wwCalendars.canShare = canShare;
  }
  final bool? canViewPrivateItems = jsonConvert.convert<bool>(
      json['can_view_private_items']);
  if (canViewPrivateItems != null) {
    wwCalendars.canViewPrivateItems = canViewPrivateItems;
  }
  final bool? canEdit = jsonConvert.convert<bool>(json['can_edit']);
  if (canEdit != null) {
    wwCalendars.canEdit = canEdit;
  }
  final List<
      dynamic>? allowedOnlineMeetingProviders = (json['allowed_online_meeting_providers'] as List<
      dynamic>?)?.map(
          (e) => e).toList();
  if (allowedOnlineMeetingProviders != null) {
    wwCalendars.allowedOnlineMeetingProviders = allowedOnlineMeetingProviders;
  }
  final dynamic defaultOnlineMeetingProvider = json['default_online_meeting_provider'];
  if (defaultOnlineMeetingProvider != null) {
    wwCalendars.defaultOnlineMeetingProvider = defaultOnlineMeetingProvider;
  }
  final bool? isTallyingResponses = jsonConvert.convert<bool>(
      json['is_tallying_responses']);
  if (isTallyingResponses != null) {
    wwCalendars.isTallyingResponses = isTallyingResponses;
  }
  final bool? isRemovable = jsonConvert.convert<bool>(json['is_removable']);
  if (isRemovable != null) {
    wwCalendars.isRemovable = isRemovable;
  }
  final String? ownerName = jsonConvert.convert<String>(json['owner_name']);
  if (ownerName != null) {
    wwCalendars.ownerName = ownerName;
  }
  final String? ownerEmail = jsonConvert.convert<String>(json['owner_email']);
  if (ownerEmail != null) {
    wwCalendars.ownerEmail = ownerEmail;
  }
  return wwCalendars;
}

Map<String, dynamic> $WwCalendarsToJson(WwCalendars entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['name'] = entity.name;
  data['color'] = entity.color;
  data['hex_color'] = entity.hexColor;
  data['is_default_calendar'] = entity.isDefaultCalendar;
  data['change_key'] = entity.changeKey;
  data['can_share'] = entity.canShare;
  data['can_view_private_items'] = entity.canViewPrivateItems;
  data['can_edit'] = entity.canEdit;
  data['allowed_online_meeting_providers'] =
      entity.allowedOnlineMeetingProviders;
  data['default_online_meeting_provider'] = entity.defaultOnlineMeetingProvider;
  data['is_tallying_responses'] = entity.isTallyingResponses;
  data['is_removable'] = entity.isRemovable;
  data['owner_name'] = entity.ownerName;
  data['owner_email'] = entity.ownerEmail;
  return data;
}

extension WwCalendarsExtension on WwCalendars {
  WwCalendars copyWith({
    String? id,
    String? name,
    String? color,
    String? hexColor,
    bool? isDefaultCalendar,
    dynamic changeKey,
    bool? canShare,
    bool? canViewPrivateItems,
    bool? canEdit,
    List<dynamic>? allowedOnlineMeetingProviders,
    dynamic defaultOnlineMeetingProvider,
    bool? isTallyingResponses,
    bool? isRemovable,
    String? ownerName,
    String? ownerEmail,
  }) {
    return WwCalendars()
      ..id = id ?? this.id
      ..name = name ?? this.name
      ..color = color ?? this.color
      ..hexColor = hexColor ?? this.hexColor
      ..isDefaultCalendar = isDefaultCalendar ?? this.isDefaultCalendar
      ..changeKey = changeKey ?? this.changeKey
      ..canShare = canShare ?? this.canShare
      ..canViewPrivateItems = canViewPrivateItems ?? this.canViewPrivateItems
      ..canEdit = canEdit ?? this.canEdit
      ..allowedOnlineMeetingProviders = allowedOnlineMeetingProviders ??
          this.allowedOnlineMeetingProviders
      ..defaultOnlineMeetingProvider = defaultOnlineMeetingProvider ??
          this.defaultOnlineMeetingProvider
      ..isTallyingResponses = isTallyingResponses ?? this.isTallyingResponses
      ..isRemovable = isRemovable ?? this.isRemovable
      ..ownerName = ownerName ?? this.ownerName
      ..ownerEmail = ownerEmail ?? this.ownerEmail;
  }
}

WwPagination $WwPaginationFromJson(Map<String, dynamic> json) {
  final WwPagination wwPagination = WwPagination();
  final int? pageSize = jsonConvert.convert<int>(json['page_size']);
  if (pageSize != null) {
    wwPagination.pageSize = pageSize;
  }
  final dynamic nextPageToken = json['next_page_token'];
  if (nextPageToken != null) {
    wwPagination.nextPageToken = nextPageToken;
  }
  final bool? hasMore = jsonConvert.convert<bool>(json['has_more']);
  if (hasMore != null) {
    wwPagination.hasMore = hasMore;
  }
  final dynamic totalCount = json['total_count'];
  if (totalCount != null) {
    wwPagination.totalCount = totalCount;
  }
  return wwPagination;
}

Map<String, dynamic> $WwPaginationToJson(WwPagination entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['page_size'] = entity.pageSize;
  data['next_page_token'] = entity.nextPageToken;
  data['has_more'] = entity.hasMore;
  data['total_count'] = entity.totalCount;
  return data;
}

extension WwPaginationExtension on WwPagination {
  WwPagination copyWith({
    int? pageSize,
    dynamic nextPageToken,
    bool? hasMore,
    dynamic totalCount,
  }) {
    return WwPagination()
      ..pageSize = pageSize ?? this.pageSize
      ..nextPageToken = nextPageToken ?? this.nextPageToken
      ..hasMore = hasMore ?? this.hasMore
      ..totalCount = totalCount ?? this.totalCount;
  }
}