import 'package:elearning_mobile/core/network/models/paged_result.dart';
import 'package:elearning_mobile/core/result.dart';
import 'package:elearning_mobile/features/home/data/models/course_category.dart';
import 'package:elearning_mobile/features/home/data/models/course.dart';
import 'package:elearning_mobile/features/home/domain/models/course_level.dart';

abstract class CourseRepository {
  Future<Result<List<CourseCategory>>> getCategories();
  Future<Result<PagedResult<Course>>> getCourses({
    String? title,
    CourseCategory? category,
    CourseLevel? level,
    int page = 1,
  });
}
