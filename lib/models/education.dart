import 'package:json_annotation/json_annotation.dart';

part 'education.g.dart';

DateTime _dateTimeFromJson(String value) => DateTime.parse(value);

String _dateTimeToJson(DateTime value) {
  final year = value.year.toString().padLeft(4, '0');
  final month = value.month.toString().padLeft(2, '0');
  final day = value.day.toString().padLeft(2, '0');

  return '$year-$month-$day';
}

DateTime? _nullableDateTimeFromJson(String? value) {
  if (value == null) return null;
  return DateTime.parse(value);
}

String? _nullableDateTimeToJson(DateTime? value) {
  if (value == null) return null;
  return _dateTimeToJson(value);
}

@JsonSerializable(fieldRename: FieldRename.snake)
class Education {
  const Education({
    this.id,
    required this.institution,
    required this.degree,
    required this.description,
    required this.startedAt,
    this.endedAt,
    this.starCount = 0,
    this.isStarred = false,
  });

  factory Education.fromJson(Map<String, dynamic> json) =>
      _$EducationFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;

  final String institution;
  final String degree;
  final String description;

  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime startedAt;

  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? endedAt;

  @JsonKey(includeToJson: false, defaultValue: 0)
  final int starCount;

  @JsonKey(includeToJson: false, defaultValue: false)
  final bool isStarred;

  Map<String, dynamic> toJson() => _$EducationToJson(this);
}
