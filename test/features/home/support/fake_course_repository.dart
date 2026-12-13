import 'dart:async';

import 'package:elearning_mobile/core/network/models/paged_result.dart';
import 'package:elearning_mobile/core/network/models/pagination_meta_model.dart';
import 'package:elearning_mobile/core/result.dart';
import 'package:elearning_mobile/features/home/data/models/course.dart';
import 'package:elearning_mobile/features/home/data/models/course_category.dart';
import 'package:elearning_mobile/features/home/domain/models/course_level.dart';
import 'package:elearning_mobile/features/home/domain/repositories/course_repository.dart';

class CourseRequest {
  CourseRequest({this.title, this.category, this.level, required this.page});

  final String? title;
  final CourseCategory? category;
  final CourseLevel? level;
  final int page;
}

class FakeCourseRepository implements CourseRepository {
  final List<CourseRequest> requests = [];
  final List<Completer<Result<PagedResult<Course>>>> pendingResponses = [];

  Future<Result<PagedResult<Course>>> Function(CourseRequest) onGetCourses =
      (request) async => Result.ok(buildPage(page: request.page));

  List<CourseCategory> categories = [];
  Exception? categoriesError;

  @override
  Future<Result<List<CourseCategory>>> getCategories() async {
    final error = categoriesError;
    if (error != null) {
      return Result.error(error);
    }
    return Result.ok(categories);
  }

  @override
  Future<Result<PagedResult<Course>>> getCourses({
    String? title,
    CourseCategory? category,
    CourseLevel? level,
    int page = 1,
  }) {
    final request = CourseRequest(
      title: title,
      category: category,
      level: level,
      page: page,
    );
    requests.add(request);
    return onGetCourses(request);
  }

  Completer<Result<PagedResult<Course>>> holdNextResponse() {
    final completer = Completer<Result<PagedResult<Course>>>();
    final previousHandler = onGetCourses;
    onGetCourses = (request) {
      onGetCourses = previousHandler;
      pendingResponses.add(completer);
      return completer.future;
    };
    return completer;
  }
}

Course buildCourse(int id, {String? title}) {
  return Course.fromJson({
    'id': id,
    'title': title ?? 'Course $id',
    'slug': 'course-$id',
    'level': 'beginner',
    'price': '10.0',
    'total_lessons': 5,
    'category': {'id': 1, 'name': 'Programming'},
    'teacher': {'id': 2, 'name': 'Teacher User'},
  });
}

PagedResult<Course> buildPage({
  required int page,
  int totalPages = 1,
  int itemCount = 2,
}) {
  final firstId = (page - 1) * 100;
  return PagedResult(
    items: [
      for (var index = 1; index <= itemCount; index++)
        buildCourse(firstId + index),
    ],
    meta: PaginationMetaModel(
      page: page,
      perPage: 20,
      totalPages: totalPages,
      totalCount: totalPages * itemCount,
    ),
  );
}
