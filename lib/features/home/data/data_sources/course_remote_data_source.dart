import 'dart:io';

import 'package:elearning_mobile/app/logger/app_logger.dart';
import 'package:elearning_mobile/core/exceptions/app_exception.dart';
import 'package:elearning_mobile/core/network/api_client.dart';
import 'package:elearning_mobile/core/network/models/paged_result.dart';
import 'package:elearning_mobile/core/network/models/pagination_meta_model.dart';
import 'package:elearning_mobile/core/result.dart';
import 'package:elearning_mobile/features/home/data/models/course_category.dart';
import 'package:elearning_mobile/features/home/data/models/course.dart';
import 'package:elearning_mobile/features/home/domain/models/course_level.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'course_remote_data_source.g.dart';

@riverpod
CourseRemoteDataSource courseRemoteDataSource(Ref ref) {
  return CourseRemoteDataSource(ref.watch(apiClientProvider));
}

class CourseRemoteDataSource {
  final String _courseCategoryEndpoint = '/course_categories';
  final String _coursesEndpoint = '/courses';

  final ApiClient _apiClient;

  CourseRemoteDataSource(this._apiClient);

  Future<Result<List<CourseCategory>>> getCategories() async {
    try {
      final response = await _apiClient.get(_courseCategoryEndpoint);

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['data'];
        final courses = data
            .map((categoryJson) => CourseCategory.fromJson(categoryJson))
            .toList();

        return Result.ok(courses);
      } else {
        return Result.error(HttpException('Invalid response'));
      }
    } on AppException catch (exception) {
      return Result.error(exception);
    }
  }

  Future<Result<PagedResult<Course>>> getCourses({
    String? title,
    CourseCategory? category,
    CourseLevel? level,
    int page = 1,
  }) async {
    try {
      final response = await _apiClient.get(
        _coursesEndpoint,
        queryParameters: {
          'q[title_i_cont]': ?title,
          'q[category_id_eq]': ?category?.id,
          'q[level_eq]': ?level?.apiValue,
          'page': page,
        },
      );
      AppLogger.info('Request URL: ${response.requestOptions.uri}');

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['data'];
        final Map<String, dynamic> meta = response.data['meta'];
        PaginationMetaModel paginationMeta = PaginationMetaModel.fromJson(meta);
        final courses = data
            .map((categoryJson) => Course.fromJson(categoryJson))
            .toList();
        final pagedResult = PagedResult(items: courses, meta: paginationMeta);

        return Result.ok(pagedResult);
      } else {
        return Result.error(HttpException('Invalid response'));
      }
    } on AppException catch (exception) {
      return Result.error(exception);
    }
  }

  Future<Result<List<Course>>> getCoursesByTitle(String keyword) async {
    try {
      final response = await _apiClient.get(
        _coursesEndpoint,
        queryParameters: {'title_eq': keyword},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['data'];
        final courses = data
            .map((categoryJson) => Course.fromJson(categoryJson))
            .toList();

        return Result.ok(courses);
      } else {
        return Result.error(HttpException('Invalid response'));
      }
    } on AppException catch (exception) {
      return Result.error(exception);
    }
  }
}
