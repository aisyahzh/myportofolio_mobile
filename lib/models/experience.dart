import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

/// Category values accepted by the Django `Experience` model, with labels.
const Map<String, String> experienceCategories = {
  'organization': 'Organization',
  'committee': 'Committee',
  'internship': 'Internship',
  'research': 'Research',
  'volunteer': 'Volunteer',
  'part-time': 'Part-Time',
  'full-time': 'Full-Time',
  'freelance': 'Freelance',
};

/// Mirrors `ExperienceSerializer` from the Django REST Framework backend.
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    this.id,
    required this.title,
    required this.role,
    required this.description,
    this.category = 'full-time',
    this.thumbnail,
    required this.startedAt,
    this.endedAt,
    this.starCount = 0,
    this.isStarred = false,
    this.starredByNames = '',
  });

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;

  final String title;
  final String role;
  final String description;
  final String category;
  final String? thumbnail;
  final DateTime startedAt;
  final DateTime? endedAt;

  @JsonKey(includeToJson: false)
  final int starCount;

  @JsonKey(includeToJson: false)
  final bool isStarred;

  @JsonKey(includeToJson: false)
  final String starredByNames;

  String get categoryLabel => experienceCategories[category] ?? category;

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}
