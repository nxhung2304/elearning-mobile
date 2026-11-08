// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Teacher _$TeacherModelFromJson(Map<String, dynamic> json) =>
    Teacher(id: (json['id'] as num).toInt(), name: json['name'] as String);

Map<String, dynamic> _$TeacherModelToJson(Teacher instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

const _$TeacherModelJsonSchema = {
  r'$schema': 'https://json-schema.org/draft/2020-12/schema',
  'type': 'object',
  'properties': {
    'id': {'type': 'integer'},
    'name': {'type': 'string'},
  },
  'required': ['id', 'name'],
};
