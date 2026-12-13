import 'package:elearning_mobile/core/exceptions/network_exception.dart';
import 'package:elearning_mobile/core/exceptions/unauthorized_exception.dart';
import 'package:elearning_mobile/core/result.dart';
import 'package:elearning_mobile/features/home/data/data_sources/course_remote_data_source.dart';
import 'package:elearning_mobile/features/home/data/models/course_category.dart';
import 'package:elearning_mobile/features/home/domain/models/course_level.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_api_client.dart';
import '../../support/sample_responses.dart';

void main() {
  late FakeApiClient apiClient;
  late CourseRemoteDataSource dataSource;

  setUp(() {
    apiClient = FakeApiClient();
    dataSource = CourseRemoteDataSource(apiClient);
  });

  group('getCourses parsing', () {
    test('parses price string and level name of the sample courses', () async {
      apiClient.responseBody = coursesPageResponse;

      final result = await dataSource.getCourses();

      final courses = (result as Ok).value.items;
      expect(courses, hasLength(2));
      expect(courses[0].price, 0.0);
      expect(courses[0].level, 'intermediate');
      expect(courses[1].price, 99.99);
      expect(courses[1].level, 'beginner');
      expect(courses[1].category.name, 'Programming');
    });

    test('accepts a null teacher name', () async {
      apiClient.responseBody = courseWithoutTeacherNameResponse;

      final result = await dataSource.getCourses();

      final course = (result as Ok).value.items.single;
      expect(course.teacher.name, isNull);
    });

    test('parses pagination meta', () async {
      apiClient.responseBody = coursesPageResponse;

      final result = await dataSource.getCourses();

      final meta = (result as Ok).value.meta;
      expect(meta.page, 1);
      expect(meta.perPage, 20);
      expect(meta.totalPages, 1);
      expect(meta.totalCount, 2);
    });

    test('returns an empty list without error for an empty response', () async {
      apiClient.responseBody = emptyCoursesResponse;

      final result = await dataSource.getCourses();

      expect(result, isA<Ok>());
      expect((result as Ok).value.items, isEmpty);
    });

    test('returns an empty list without error past the last page', () async {
      apiClient.responseBody = pastLastPageResponse;

      final result = await dataSource.getCourses(page: 999);

      expect(result, isA<Ok>());
      final pagedResult = (result as Ok).value;
      expect(pagedResult.items, isEmpty);
      expect(pagedResult.meta.page, 999);
    });
  });

  group('getCourses query parameters', () {
    setUp(() => apiClient.responseBody = coursesPageResponse);

    test('sends only the page when no filter is set', () async {
      await dataSource.getCourses();

      expect(apiClient.lastPath, '/courses');
      expect(apiClient.lastQueryParameters, {'page': 1});
    });

    test('sends every filter with the backend parameter names', () async {
      await dataSource.getCourses(
        title: 'rails',
        category: CourseCategory(id: 3, name: 'Web Development'),
        level: CourseLevel.advanced,
        page: 2,
      );

      expect(apiClient.lastQueryParameters, {
        'q[title_i_cont]': 'rails',
        'q[category_id_eq]': 3,
        'q[level_eq]': 2,
        'page': 2,
      });
    });

    test('maps each level to its number', () async {
      final levelToNumber = {
        CourseLevel.beginner: 0,
        CourseLevel.intermediate: 1,
        CourseLevel.advanced: 2,
      };

      for (final entry in levelToNumber.entries) {
        await dataSource.getCourses(level: entry.key);
        expect(apiClient.lastQueryParameters?['q[level_eq]'], entry.value);
      }
    });
  });

  group('getCourses errors', () {
    test('returns an error for a non-200 status', () async {
      apiClient.responseBody = emptyCoursesResponse;
      apiClient.statusCode = 500;

      final result = await dataSource.getCourses();

      expect(result, isA<Error>());
    });

    test('returns the unauthorized error from the api client', () async {
      apiClient.exceptionToThrow = UnauthorizedException();

      final result = await dataSource.getCourses();

      expect((result as Error).error, isA<UnauthorizedException>());
    });

    test('returns the network error from the api client', () async {
      apiClient.exceptionToThrow = NetworkException();

      final result = await dataSource.getCourses();

      expect((result as Error).error, isA<NetworkException>());
    });
  });

  group('getCategories', () {
    test('parses id, name and parent id', () async {
      apiClient.responseBody = courseCategoriesResponse;

      final result = await dataSource.getCategories();

      final categories = (result as Ok<List<CourseCategory>>).value;
      expect(apiClient.lastPath, '/course_categories');
      expect(categories.map((category) => category.id), [3, 2, 1]);
      expect(categories.map((category) => category.parentId), [1, null, null]);
    });

    test('returns the error from the api client', () async {
      apiClient.exceptionToThrow = NetworkException();

      final result = await dataSource.getCategories();

      expect(result, isA<Error>());
    });
  });
}
