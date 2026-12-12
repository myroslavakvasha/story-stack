import 'package:json_annotation/json_annotation.dart';
import 'package:story_stack/domain/entity/story.dart';

part 'story_dto.g.dart';

@JsonSerializable()
class StoryDto {
  final String by;
  final int? descendants;
  final int id;
  final List<int>? kids;
  final int score;
  final int time;
  final String title;
  final String type;
  final String? url;

  const StoryDto(
      this.by,
      this.descendants,
      this.id,
      this.kids,
      this.score,
      this.time,
      this.title,
      this.type,
      this.url,
      );

  factory StoryDto.fromJson(Map<String, dynamic> json) => _$StoryDtoFromJson(json);

  Map<String, dynamic> toJson() => _$StoryDtoToJson(this);

  Story toDomain() => Story(by, descendants, id, kids, score, time, title, type, url);
}