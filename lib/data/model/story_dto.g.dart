// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoryDto _$StoryDtoFromJson(Map<String, dynamic> json) => StoryDto(
  json['by'] as String,
  (json['descendants'] as num?)?.toInt(),
  (json['id'] as num).toInt(),
  (json['kids'] as List<dynamic>?)?.map((e) => (e as num).toInt()).toList(),
  (json['score'] as num).toInt(),
  (json['time'] as num).toInt(),
  json['title'] as String,
  json['type'] as String,
  json['url'] as String?,
);

Map<String, dynamic> _$StoryDtoToJson(StoryDto instance) => <String, dynamic>{
  'by': instance.by,
  'descendants': instance.descendants,
  'id': instance.id,
  'kids': instance.kids,
  'score': instance.score,
  'time': instance.time,
  'title': instance.title,
  'type': instance.type,
  'url': instance.url,
};
