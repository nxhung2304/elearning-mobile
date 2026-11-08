import 'package:elearning_mobile/core/result.dart';
import 'package:elearning_mobile/features/home/data/models/course.dart';
import 'package:elearning_mobile/features/home/data/models/course_category.dart';
import 'package:elearning_mobile/features/home/data/repositories/course_repository_impl.dart';
import 'package:elearning_mobile/features/home/domain/models/course_level.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'courses_controller.g.dart';

@riverpod
class CoursesController extends _$CoursesController {
  CourseCategory? _category;
  CourseLevel? _level;
  String? _title;

  @override
  Future<List<Course>> build() async {
    final repository = ref.watch(courseRepositoryProvider);
    final result = await repository.getCourses();

    switch (result) {
      case Ok(value: final courses):
        return courses;
      case Error(error: final e):
        throw e;
    }
  }

  Future<List<Course>> filterCoursesByTitle(String title) async {
    state = const AsyncLoading();

    _title = title;

    final repository = ref.watch(courseRepositoryProvider);
    final result = await repository.getCourses(title: title, category: _category, level: _level);

    switch (result) {
      case Ok(value: final courses):
        state = AsyncData(courses);
        return courses;
      case Error(error: final e):
        state = AsyncError(e, StackTrace.current);
        return [];
    }
  }

  Future<List<Course>> filterCoursesByLevel(CourseLevel? level) async {
    state = const AsyncLoading();

    _level = level;

    final repository = ref.watch(courseRepositoryProvider);
    final result = await repository.getCourses(level: level, title: _title, category: _category);

    switch (result) {
      case Ok(value: final courses):
        state = AsyncData(courses);
        return courses;
      case Error(error: final e):
        state = AsyncError(e, StackTrace.current);
        return [];
    }
  }

  Future<List<Course>> filterCoursesByCategory(CourseCategory? category) async {
    state = const AsyncLoading();

    _category = category;

    final repository = ref.watch(courseRepositoryProvider);
    final result = await repository.getCourses(category: category, title: _title, level: _level);

    switch (result) {
      case Ok(value: final courses):
        state = AsyncData(courses);
        return courses;
      case Error(error: final e):
        state = AsyncError(e, StackTrace.current);
        return [];
    }
  }

  Future<List<Course>> retry() async {
    state = const AsyncLoading();

    final repository = ref.watch(courseRepositoryProvider);
    final result = await repository.getCourses(
      title: _title,
      category: _category,
      level: _level,
    );

    switch (result) {
      case Ok(value: final courses):
        state = AsyncData(courses);
        return courses;
      case Error(error: final e):
        state = AsyncError(e, StackTrace.current);
        return [];
    }
  }

  Future<void> resetFilters() async {
    _title = null;
    _category = null;
    _level = null;

    state = const AsyncLoading();

    final repository = ref.watch(courseRepositoryProvider);
    final result = await repository.getCourses();

    switch (result) {
      case Ok(value: final courses):
        state = AsyncData(courses);
        break;
      case Error(error: final e):
        state = AsyncError(e, StackTrace.current);
        break;
    }
  }
}
