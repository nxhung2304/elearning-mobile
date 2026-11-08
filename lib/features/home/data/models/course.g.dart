// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Course _$CourseFromJson(Map<String, dynamic> json) => Course(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  slug: json['slug'] as String,
  level: json['level'] as String,
  price: double.parse(json['price'] as String),
  totalLessons: (json['total_lessons'] as num).toInt(),
  category: CourseCategory.fromJson(json['category'] as Map<String, dynamic>),
  teacher: Teacher.fromJson(json['teacher'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CourseToJson(Course instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'slug': instance.slug,
  'level': instance.level,
  'price': instance.price,
  'total_lessons': instance.totalLessons,
  'category': instance.category,
  'teacher': instance.teacher,
};

const _$CourseJsonSchema = {
  r'$schema': 'https://json-schema.org/draft/2020-12/schema',
  'type': 'object',
  'properties': {
    'id': {'type': 'integer'},
    'title': {'type': 'string'},
    'slug': {'type': 'string'},
    'level': {'type': 'string'},
    'price': {'type': 'number'},
    'total_lessons': {'type': 'integer'},
    'category': {r'$ref': r'#/$defs/CourseCategory'},
    'teacher': {r'$ref': r'#/$defs/Teacher'},
  },
  'required': [
    'id',
    'title',
    'slug',
    'level',
    'price',
    'total_lessons',
    'category',
    'teacher',
  ],
  r'$defs': {
    'CourseCategory': {
      'type': 'object',
      'properties': {
        'id': {'type': 'integer'},
        'name': {'type': 'string'},
        'parent_id': {'type': 'integer'},
      },
      'required': ['id', 'name'],
    },
    'Teacher': {
      'type': 'object',
      'properties': {
        'id': {'type': 'integer'},
        'name': {'type': 'string'},
      },
      'required': ['id', 'name'],
    },
  },
};
