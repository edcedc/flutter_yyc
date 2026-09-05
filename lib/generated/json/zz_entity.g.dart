import 'package:flutter_yyc/generated/json/base/json_convert_content.dart';
import 'package:flutter_yyc/zz_entity.dart';

ZzEntity $ZzEntityFromJson(Map<String, dynamic> json) {
  final ZzEntity zzEntity = ZzEntity();
  final bool? success = jsonConvert.convert<bool>(json['success']);
  if (success != null) {
    zzEntity.success = success;
  }
  final int? count = jsonConvert.convert<int>(json['count']);
  if (count != null) {
    zzEntity.count = count;
  }
  final List<ZzTasks>? tasks = (json['tasks'] as List<dynamic>?)?.map(
          (e) => jsonConvert.convert<ZzTasks>(e) as ZzTasks).toList();
  if (tasks != null) {
    zzEntity.tasks = tasks;
  }
  final ZzCacheInfo? cacheInfo = jsonConvert.convert<ZzCacheInfo>(
      json['cache_info']);
  if (cacheInfo != null) {
    zzEntity.cacheInfo = cacheInfo;
  }
  return zzEntity;
}

Map<String, dynamic> $ZzEntityToJson(ZzEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['success'] = entity.success;
  data['count'] = entity.count;
  data['tasks'] = entity.tasks?.map((v) => v.toJson()).toList();
  data['cache_info'] = entity.cacheInfo?.toJson();
  return data;
}

extension ZzEntityExtension on ZzEntity {
  ZzEntity copyWith({
    bool? success,
    int? count,
    List<ZzTasks>? tasks,
    ZzCacheInfo? cacheInfo,
  }) {
    return ZzEntity()
      ..success = success ?? this.success
      ..count = count ?? this.count
      ..tasks = tasks ?? this.tasks
      ..cacheInfo = cacheInfo ?? this.cacheInfo;
  }
}

ZzTasks $ZzTasksFromJson(Map<String, dynamic> json) {
  final ZzTasks zzTasks = ZzTasks();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    zzTasks.id = id;
  }
  final String? taskType = jsonConvert.convert<String>(json['task_type']);
  if (taskType != null) {
    zzTasks.taskType = taskType;
  }
  final int? moodleTaskId = jsonConvert.convert<int>(json['moodle_task_id']);
  if (moodleTaskId != null) {
    zzTasks.moodleTaskId = moodleTaskId;
  }
  final int? courseId = jsonConvert.convert<int>(json['course_id']);
  if (courseId != null) {
    zzTasks.courseId = courseId;
  }
  final int? course = jsonConvert.convert<int>(json['course']);
  if (course != null) {
    zzTasks.course = course;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    zzTasks.name = name;
  }
  final String? intro = jsonConvert.convert<String>(json['intro']);
  if (intro != null) {
    zzTasks.intro = intro;
  }
  final String? activity = jsonConvert.convert<String>(json['activity']);
  if (activity != null) {
    zzTasks.activity = activity;
  }
  final int? cmid = jsonConvert.convert<int>(json['cmid']);
  if (cmid != null) {
    zzTasks.cmid = cmid;
  }
  final String? attachmentFilename = jsonConvert.convert<String>(
      json['attachment_filename']);
  if (attachmentFilename != null) {
    zzTasks.attachmentFilename = attachmentFilename;
  }
  final String? attachmentFileurl = jsonConvert.convert<String>(
      json['attachment_fileurl']);
  if (attachmentFileurl != null) {
    zzTasks.attachmentFileurl = attachmentFileurl;
  }
  final int? officialDeadline = jsonConvert.convert<int>(
      json['official_deadline']);
  if (officialDeadline != null) {
    zzTasks.officialDeadline = officialDeadline;
  }
  final int? openTime = jsonConvert.convert<int>(json['open_time']);
  if (openTime != null) {
    zzTasks.openTime = openTime;
  }
  final int? llmDeadline = jsonConvert.convert<int>(json['llm_deadline']);
  if (llmDeadline != null) {
    zzTasks.llmDeadline = llmDeadline;
  }
  final String? llmConfidence = jsonConvert.convert<String>(
      json['llm_confidence']);
  if (llmConfidence != null) {
    zzTasks.llmConfidence = llmConfidence;
  }
  final int? finalDeadline = jsonConvert.convert<int>(json['final_deadline']);
  if (finalDeadline != null) {
    zzTasks.finalDeadline = finalDeadline;
  }
  final String? deadlineSource = jsonConvert.convert<String>(
      json['deadline_source']);
  if (deadlineSource != null) {
    zzTasks.deadlineSource = deadlineSource;
  }
  final bool? addedToCalendar = jsonConvert.convert<bool>(
      json['added_to_calendar']);
  if (addedToCalendar != null) {
    zzTasks.addedToCalendar = addedToCalendar;
  }
  final String? calendarEventId = jsonConvert.convert<String>(
      json['calendar_event_id']);
  if (calendarEventId != null) {
    zzTasks.calendarEventId = calendarEventId;
  }
  final String? addedToCalendarAt = jsonConvert.convert<String>(
      json['added_to_calendar_at']);
  if (addedToCalendarAt != null) {
    zzTasks.addedToCalendarAt = addedToCalendarAt;
  }
  final bool? needUpdate = jsonConvert.convert<bool>(json['need_update']);
  if (needUpdate != null) {
    zzTasks.needUpdate = needUpdate;
  }
  final String? lastSyncedAt = jsonConvert.convert<String>(
      json['last_synced_at']);
  if (lastSyncedAt != null) {
    zzTasks.lastSyncedAt = lastSyncedAt;
  }
  final String? url = jsonConvert.convert<String>(json['url']);
  if (url != null) {
    zzTasks.url = url;
  }
  final String? deadlineReadable = jsonConvert.convert<String>(
      json['deadline_readable']);
  if (deadlineReadable != null) {
    zzTasks.deadlineReadable = deadlineReadable;
  }
  return zzTasks;
}

Map<String, dynamic> $ZzTasksToJson(ZzTasks entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['task_type'] = entity.taskType;
  data['moodle_task_id'] = entity.moodleTaskId;
  data['course_id'] = entity.courseId;
  data['course'] = entity.course;
  data['name'] = entity.name;
  data['intro'] = entity.intro;
  data['activity'] = entity.activity;
  data['cmid'] = entity.cmid;
  data['attachment_filename'] = entity.attachmentFilename;
  data['attachment_fileurl'] = entity.attachmentFileurl;
  data['official_deadline'] = entity.officialDeadline;
  data['open_time'] = entity.openTime;
  data['llm_deadline'] = entity.llmDeadline;
  data['llm_confidence'] = entity.llmConfidence;
  data['final_deadline'] = entity.finalDeadline;
  data['deadline_source'] = entity.deadlineSource;
  data['added_to_calendar'] = entity.addedToCalendar;
  data['calendar_event_id'] = entity.calendarEventId;
  data['added_to_calendar_at'] = entity.addedToCalendarAt;
  data['need_update'] = entity.needUpdate;
  data['last_synced_at'] = entity.lastSyncedAt;
  data['url'] = entity.url;
  data['deadline_readable'] = entity.deadlineReadable;
  return data;
}

extension ZzTasksExtension on ZzTasks {
  ZzTasks copyWith({
    int? id,
    String? taskType,
    int? moodleTaskId,
    int? courseId,
    int? course,
    String? name,
    String? intro,
    String? activity,
    int? cmid,
    String? attachmentFilename,
    String? attachmentFileurl,
    int? officialDeadline,
    int? openTime,
    int? llmDeadline,
    String? llmConfidence,
    int? finalDeadline,
    String? deadlineSource,
    bool? addedToCalendar,
    String? calendarEventId,
    String? addedToCalendarAt,
    bool? needUpdate,
    String? lastSyncedAt,
    String? url,
    String? deadlineReadable,
  }) {
    return ZzTasks()
      ..id = id ?? this.id
      ..taskType = taskType ?? this.taskType
      ..moodleTaskId = moodleTaskId ?? this.moodleTaskId
      ..courseId = courseId ?? this.courseId
      ..course = course ?? this.course
      ..name = name ?? this.name
      ..intro = intro ?? this.intro
      ..activity = activity ?? this.activity
      ..cmid = cmid ?? this.cmid
      ..attachmentFilename = attachmentFilename ?? this.attachmentFilename
      ..attachmentFileurl = attachmentFileurl ?? this.attachmentFileurl
      ..officialDeadline = officialDeadline ?? this.officialDeadline
      ..openTime = openTime ?? this.openTime
      ..llmDeadline = llmDeadline ?? this.llmDeadline
      ..llmConfidence = llmConfidence ?? this.llmConfidence
      ..finalDeadline = finalDeadline ?? this.finalDeadline
      ..deadlineSource = deadlineSource ?? this.deadlineSource
      ..addedToCalendar = addedToCalendar ?? this.addedToCalendar
      ..calendarEventId = calendarEventId ?? this.calendarEventId
      ..addedToCalendarAt = addedToCalendarAt ?? this.addedToCalendarAt
      ..needUpdate = needUpdate ?? this.needUpdate
      ..lastSyncedAt = lastSyncedAt ?? this.lastSyncedAt
      ..url = url ?? this.url
      ..deadlineReadable = deadlineReadable ?? this.deadlineReadable;
  }
}

ZzCacheInfo $ZzCacheInfoFromJson(Map<String, dynamic> json) {
  final ZzCacheInfo zzCacheInfo = ZzCacheInfo();
  final String? source = jsonConvert.convert<String>(json['source']);
  if (source != null) {
    zzCacheInfo.source = source;
  }
  final String? architecture = jsonConvert.convert<String>(
      json['architecture']);
  if (architecture != null) {
    zzCacheInfo.architecture = architecture;
  }
  return zzCacheInfo;
}

Map<String, dynamic> $ZzCacheInfoToJson(ZzCacheInfo entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['source'] = entity.source;
  data['architecture'] = entity.architecture;
  return data;
}

extension ZzCacheInfoExtension on ZzCacheInfo {
  ZzCacheInfo copyWith({
    String? source,
    String? architecture,
  }) {
    return ZzCacheInfo()
      ..source = source ?? this.source
      ..architecture = architecture ?? this.architecture;
  }
}