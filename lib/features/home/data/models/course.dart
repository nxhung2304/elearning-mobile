import 'package:elearning_mobile/features/home/data/models/course_category.dart';
import 'package:elearning_mobile/features/home/data/models/teacher.dart';
import 'package:json_annotation/json_annotation.dart';

part 'course.g.dart';

@JsonSerializable(createJsonSchema: true, fieldRename: FieldRename.snake)
class Course {
  final int id;
  final String title;
  final String slug;
  final String level;
  @JsonKey(fromJson: double.parse)
  final double price;
  final int totalLessons;
  final CourseCategory category;
  final Teacher teacher;

  Course({
    required this.id,
    required this.title,
    required this.slug,
    required this.level,
    required this.price,
    required this.totalLessons,
    required this.category,
    required this.teacher,
  });

  factory Course.fromJson(Map<String, dynamic> json) => _$CourseFromJson(json);

  Map<String, dynamic> toJson() => _$CourseToJson(this);

  static const jsonSchema = _$CourseJsonSchema;
}
