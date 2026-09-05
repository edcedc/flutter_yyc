import 'package:flutter_yyc/generated/json/base/json_field.dart';
import 'package:flutter_yyc/generated/json/ww_entity.g.dart';
import 'dart:convert';
export 'package:flutter_yyc/generated/json/ww_entity.g.dart';

@JsonSerializable()
class WwEntity {
	List<WwCalendars>? calendars = [];
	WwPagination? pagination;

	WwEntity();

	factory WwEntity.fromJson(Map<String, dynamic> json) => $WwEntityFromJson(json);

	Map<String, dynamic> toJson() => $WwEntityToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class WwCalendars {
	String? id = '';
	String? name = '';
	String? color = '';
	@JSONField(name: 'hex_color')
	String? hexColor = '';
	@JSONField(name: 'is_default_calendar')
	bool? isDefaultCalendar = false;
	@JSONField(name: 'change_key')
	dynamic changeKey;
	@JSONField(name: 'can_share')
	bool? canShare = false;
	@JSONField(name: 'can_view_private_items')
	bool? canViewPrivateItems = false;
	@JSONField(name: 'can_edit')
	bool? canEdit = false;
	@JSONField(name: 'allowed_online_meeting_providers')
	List<dynamic>? allowedOnlineMeetingProviders = [];
	@JSONField(name: 'default_online_meeting_provider')
	dynamic defaultOnlineMeetingProvider;
	@JSONField(name: 'is_tallying_responses')
	bool? isTallyingResponses = false;
	@JSONField(name: 'is_removable')
	bool? isRemovable = false;
	@JSONField(name: 'owner_name')
	String? ownerName = '';
	@JSONField(name: 'owner_email')
	String? ownerEmail = '';

	WwCalendars();

	factory WwCalendars.fromJson(Map<String, dynamic> json) => $WwCalendarsFromJson(json);

	Map<String, dynamic> toJson() => $WwCalendarsToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class WwPagination {
	@JSONField(name: 'page_size')
	int? pageSize = 0;
	@JSONField(name: 'next_page_token')
	dynamic nextPageToken;
	@JSONField(name: 'has_more')
	bool? hasMore = false;
	@JSONField(name: 'total_count')
	dynamic totalCount;

	WwPagination();

	factory WwPagination.fromJson(Map<String, dynamic> json) => $WwPaginationFromJson(json);

	Map<String, dynamic> toJson() => $WwPaginationToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}