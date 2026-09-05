import 'package:flutter_yyc/generated/json/base/json_convert_content.dart';
import 'package:flutter_yyc/qq_entity.dart';

QqEntity $QqEntityFromJson(Map<String, dynamic> json) {
  final QqEntity qqEntity = QqEntity();
  final bool? success = jsonConvert.convert<bool>(json['success']);
  if (success != null) {
    qqEntity.success = success;
  }
  final int? count = jsonConvert.convert<int>(json['count']);
  if (count != null) {
    qqEntity.count = count;
  }
  final List<QqTasks>? tasks = (json['tasks'] as List<dynamic>?)?.map(
          (e) => jsonConvert.convert<QqTasks>(e) as QqTasks).toList();
  if (tasks != null) {
    qqEntity.tasks = tasks;
  }
  final QqCacheInfo? cacheInfo = jsonConvert.convert<QqCacheInfo>(
      json['cache_info']);
  if (cacheInfo != null) {
    qqEntity.cacheInfo = cacheInfo;
  }
  return qqEntity;
}

Map<String, dynamic> $QqEntityToJson(QqEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['success'] = entity.success;
  data['count'] = entity.count;
  data['tasks'] = entity.tasks?.map((v) => v.toJson()).toList();
  data['cache_info'] = entity.cacheInfo?.toJson();
  return data;
}

extension QqEntityExtension on QqEntity {
  QqEntity copyWith({
    bool? success,
    int? count,
    List<QqTasks>? tasks,
    QqCacheInfo? cacheInfo,
  }) {
    return QqEntity()
      ..success = success ?? this.success
      ..count = count ?? this.count
      ..tasks = tasks ?? this.tasks
      ..cacheInfo = cacheInfo ?? this.cacheInfo;
  }
}

QqTasks $QqTasksFromJson(Map<String, dynamic> json) {
  final QqTasks qqTasks = QqTasks();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    qqTasks.id = id;
  }
  final String? taskType = jsonConvert.convert<String>(json['task_type']);
  if (taskType != null) {
    qqTasks.taskType = taskType;
  }
  final int? moodleTaskId = jsonConvert.convert<int>(json['moodle_task_id']);
  if (moodleTaskId != null) {
    qqTasks.moodleTaskId = moodleTaskId;
  }
  final int? courseId = jsonConvert.convert<int>(json['course_id']);
  if (courseId != null) {
    qqTasks.courseId = courseId;
  }
  final int? course = jsonConvert.convert<int>(json['course']);
  if (course != null) {
    qqTasks.course = course;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    qqTasks.name = name;
  }
  final String? intro = jsonConvert.convert<String>(json['intro']);
  if (intro != null) {
    qqTasks.intro = intro;
  }
  final String? activity = jsonConvert.convert<String>(json['activity']);
  if (activity != null) {
    qqTasks.activity = activity;
  }
  final int? cmid = jsonConvert.convert<int>(json['cmid']);
  if (cmid != null) {
    qqTasks.cmid = cmid;
  }
  final String? attachmentFilename = jsonConvert.convert<String>(
      json['attachment_filename']);
  if (attachmentFilename != null) {
    qqTasks.attachmentFilename = attachmentFilename;
  }
  final String? attachmentFileurl = jsonConvert.convert<String>(
      json['attachment_fileurl']);
  if (attachmentFileurl != null) {
    qqTasks.attachmentFileurl = attachmentFileurl;
  }
  final int? officialDeadline = jsonConvert.convert<int>(
      json['official_deadline']);
  if (officialDeadline != null) {
    qqTasks.officialDeadline = officialDeadline;
  }
  final int? openTime = jsonConvert.convert<int>(json['open_time']);
  if (openTime != null) {
    qqTasks.openTime = openTime;
  }
  final int? llmDeadline = jsonConvert.convert<int>(json['llm_deadline']);
  if (llmDeadline != null) {
    qqTasks.llmDeadline = llmDeadline;
  }
  final String? llmConfidence = jsonConvert.convert<String>(
      json['llm_confidence']);
  if (llmConfidence != null) {
    qqTasks.llmConfidence = llmConfidence;
  }
  final int? finalDeadline = jsonConvert.convert<int>(json['final_deadline']);
  if (finalDeadline != null) {
    qqTasks.finalDeadline = finalDeadline;
  }
  final String? deadlineSource = jsonConvert.convert<String>(
      json['deadline_source']);
  if (deadlineSource != null) {
    qqTasks.deadlineSource = deadlineSource;
  }
  final bool? addedToCalendar = jsonConvert.convert<bool>(
      json['added_to_calendar']);
  if (addedToCalendar != null) {
    qqTasks.addedToCalendar = addedToCalendar;
  }
  final String? calendarEventId = jsonConvert.convert<String>(
      json['calendar_event_id']);
  if (calendarEventId != null) {
    qqTasks.calendarEventId = calendarEventId;
  }
  final String? addedToCalendarAt = jsonConvert.convert<String>(
      json['added_to_calendar_at']);
  if (addedToCalendarAt != null) {
    qqTasks.addedToCalendarAt = addedToCalendarAt;
  }
  final bool? needUpdate = jsonConvert.convert<bool>(json['need_update']);
  if (needUpdate != null) {
    qqTasks.needUpdate = needUpdate;
  }
  final String? lastSyncedAt = jsonConvert.convert<String>(
      json['last_synced_at']);
  if (lastSyncedAt != null) {
    qqTasks.lastSyncedAt = lastSyncedAt;
  }
  final String? url = jsonConvert.convert<String>(json['url']);
  if (url != null) {
    qqTasks.url = url;
  }
  final String? deadlineReadable = jsonConvert.convert<String>(
      json['deadline_readable']);
  if (deadlineReadable != null) {
    qqTasks.deadlineReadable = deadlineReadable;
  }
  return qqTasks;
}

Map<String, dynamic> $QqTasksToJson(QqTasks entity) {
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

extension QqTasksExtension on QqTasks {
  QqTasks copyWith({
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
    return QqTasks()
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

QqCacheInfo $QqCacheInfoFromJson(Map<String, dynamic> json) {
  final QqCacheInfo qqCacheInfo = QqCacheInfo();
  final String? source = jsonConvert.convert<String>(json['source']);
  if (source != null) {
    qqCacheInfo.source = source;
  }
  final String? architecture = jsonConvert.convert<String>(
      json['architecture']);
  if (architecture != null) {
    qqCacheInfo.architecture = architecture;
  }
  return qqCacheInfo;
}

Map<String, dynamic> $QqCacheInfoToJson(QqCacheInfo entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['source'] = entity.source;
  data['architecture'] = entity.architecture;
  return data;
}

extension QqCacheInfoExtension on QqCacheInfo {
  QqCacheInfo copyWith({
    String? source,
    String? architecture,
  }) {
    return QqCacheInfo()
      ..source = source ?? this.source
      ..architecture = architecture ?? this.architecture;
  }
}