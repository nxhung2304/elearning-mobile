import 'package:elearning_mobile/core/result.dart';
import 'package:elearning_mobile/features/home/data/models/course_category.dart';
import 'package:elearning_mobile/features/home/data/repositories/course_repository_impl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'course_categories_provider.g.dart';

@riverpod
Future<List<CourseCategory>> courseCategories(Ref ref) async {
  final repository = ref.watch(courseRepositoryProvider);
  final result = await repository.getCategories();

  return switch (result) {
    Ok(value: final categories) =>
      categories.where((category) => category.parentId == null).toList(),
    Error(error: final e) => throw e,
  };
}
