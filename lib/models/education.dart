import 'package:json_annotation/json_annotation.dart';

part 'education.g.dart';

/// Mirrors `EducationSerializer` from the Django REST Framework backend.
@JsonSerializable(fieldRename: FieldRename.snake)
class Education {
  const Education({
    this.id,
    required this.institution,
    this.degree = '',
    required this.description,
    this.thumbnail,
    required this.startedAt,
    this.endedAt,
    this.starCount = 0,
    this.isStarred = false,
    this.starredByNames = '',
  });

  factory Education.fromJson(Map<String, dynamic> json) =>
      _$EducationFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;

  final String institution;
  final String degree;
  final String description;
  final String? thumbnail;
  final DateTime startedAt;
  final DateTime? endedAt;

  @JsonKey(includeToJson: false)
  final int starCount;

  @JsonKey(includeToJson: false)
  final bool isStarred;

  @JsonKey(includeToJson: false)
  final String starredByNames;

  Map<String, dynamic> toJson() => _$EducationToJson(this);
}
