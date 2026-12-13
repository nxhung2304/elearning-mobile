import 'package:json_annotation/json_annotation.dart';

part 'teacher.g.dart';

@JsonSerializable(createJsonSchema: true, fieldRename: FieldRename.snake)
class Teacher {
  final int id;
  final String? name;

  Teacher({required this.id, required this.name});

  factory Teacher.fromJson(Map<String, dynamic> json) =>
      _$TeacherFromJson(json);

  Map<String, dynamic> toJson() => _$TeacherToJson(this);

  static const jsonSchema = _$TeacherJsonSchema;
}
