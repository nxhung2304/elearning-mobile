import 'dart:io';

import 'package:elearning_mobile/core/network/models/paged_result.dart';
import 'package:elearning_mobile/core/result.dart';
import 'package:elearning_mobile/features/home/data/models/course.dart';
import 'package:elearning_mobile/features/home/data/models/course_category.dart';
import 'package:elearning_mobile/features/home/data/repositories/course_repository_impl.dart';
import 'package:elearning_mobile/features/home/domain/models/course_level.dart';
import 'package:elearning_mobile/features/home/presentation/controllers/course_list_state.dart';
import 'package:elearning_mobile/features/home/presentation/controllers/courses_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_course_repository.dart';

void main() {
  late FakeCourseRepository repository;
  late ProviderContainer container;

  CoursesController controller() =>
      container.read(coursesControllerProvider.notifier);
  AsyncValue<CourseListState> state() =>
      container.read(coursesControllerProvider);
  Future<CourseListState> loadedState() {
    container.listen(coursesControllerProvider, (_, _) {});
    return container.read(coursesControllerProvider.future);
  }

  List<int> courseIds() =>
      state().requireValue.courses.map((c) => c.id).toList();

  void failNextRequests() {
    repository.onGetCourses = (request) async =>
        Result.error(HttpException('forced error'));
  }

  void succeedRequests({int totalPages = 1}) {
    repository.onGetCourses = (request) async =>
        Result.ok(buildPage(page: request.page, totalPages: totalPages));
  }

  setUp(() {
    repository = FakeCourseRepository();
    container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [courseRepositoryProvider.overrideWithValue(repository)],
    );
  });

  tearDown(() => container.dispose());

  group('first load', () {
    test('loads page 1 with data and no next page for a single page', () async {
      await loadedState();

      expect(repository.requests.single.page, 1);
      expect(courseIds(), [1, 2]);
      expect(state().requireValue.hasNextPage, isFalse);
    });

    test('has a next page when meta says more pages exist', () async {
      succeedRequests(totalPages: 3);

      final loaded = await loadedState();

      expect(loaded.hasNextPage, isTrue);
    });

    test('returns an empty list without error', () async {
      repository.onGetCourses = (request) async =>
          Result.ok(buildPage(page: 1, itemCount: 0));

      final loaded = await loadedState();

      expect(loaded.courses, isEmpty);
    });

    test('ends in an error state when the request fails', () async {
      failNextRequests();

      await expectLater(loadedState(), throwsA(isA<HttpException>()));
      expect(state().hasError, isTrue);
    });
  });

  group('load more', () {
    setUp(() => succeedRequests(totalPages: 2));

    test('appends the next page and stops at the last page', () async {
      await loadedState();

      await controller().loadMore();

      expect(repository.requests.last.page, 2);
      expect(courseIds(), [1, 2, 101, 102]);
      expect(state().requireValue.hasNextPage, isFalse);
    });

    test('does not call the api when there is no next page', () async {
      succeedRequests(totalPages: 1);
      await loadedState();

      await controller().loadMore();

      expect(repository.requests, hasLength(1));
    });

    test('sends only one request when called twice in a row', () async {
      await loadedState();
      final held = repository.holdNextResponse();

      final firstCall = controller().loadMore();
      final secondCall = controller().loadMore();
      held.complete(Result.ok(buildPage(page: 2, totalPages: 2)));
      await Future.wait([firstCall, secondCall]);

      expect(repository.requests.where((r) => r.page == 2), hasLength(1));
      expect(courseIds(), [1, 2, 101, 102]);
    });

    test('keeps the loaded list and flags the error when it fails', () async {
      await loadedState();
      failNextRequests();

      await controller().loadMore();

      expect(courseIds(), [1, 2]);
      expect(state().requireValue.hasLoadMoreError, isTrue);
      expect(state().requireValue.isLoadingMore, isFalse);
    });

    test('retries the failed page without duplicates or gaps', () async {
      await loadedState();
      failNextRequests();
      await controller().loadMore();
      succeedRequests(totalPages: 2);

      await controller().loadMore();

      expect(repository.requests.map((r) => r.page), [1, 2, 2]);
      expect(courseIds(), [1, 2, 101, 102]);
      expect(state().requireValue.hasLoadMoreError, isFalse);
    });
  });

  group('refresh', () {
    test('replaces the list and goes back to page 1', () async {
      succeedRequests(totalPages: 2);
      await loadedState();
      await controller().loadMore();

      await controller().onRefresh();

      expect(repository.requests.last.page, 1);
      expect(courseIds(), [1, 2]);
    });

    test('keeps the old list and flags the error when it fails', () async {
      await loadedState();
      failNextRequests();

      await controller().onRefresh();

      expect(state().hasError, isFalse);
      expect(courseIds(), [1, 2]);
      expect(state().requireValue.hasRefreshError, isTrue);
    });

    test('ends in an error state when there was no data to keep', () async {
      failNextRequests();
      await expectLater(loadedState(), throwsA(isA<HttpException>()));

      await controller().onRefresh();

      expect(state().hasError, isTrue);
    });

    test('stops the load more spinner when refresh fails during it', () async {
      succeedRequests(totalPages: 2);
      await loadedState();
      final loadMoreResponse = repository.holdNextResponse();
      final loadingMore = controller().loadMore();
      failNextRequests();

      await controller().onRefresh();
      loadMoreResponse.complete(Result.ok(buildPage(page: 2, totalPages: 2)));
      await loadingMore;

      expect(state().requireValue.isLoadingMore, isFalse);
      expect(courseIds(), [1, 2]);
    });

    test('clears the error flag after a successful refresh', () async {
      await loadedState();
      failNextRequests();
      await controller().onRefresh();
      succeedRequests();

      await controller().onRefresh();

      expect(state().requireValue.hasRefreshError, isFalse);
    });

    test('flips the flag back and forth when a retry fails again', () async {
      await loadedState();
      final flagHistory = <bool>[];
      container.listen(coursesControllerProvider, (_, next) {
        final flag = next.value?.hasRefreshError;
        if (flag != null) flagHistory.add(flag);
      });
      failNextRequests();

      await controller().onRefresh();
      await controller().onRefresh();

      expect(flagHistory, containsAllInOrder([true, false, true]));
    });
  });

  group('filters', () {
    final webCategory = CourseCategory(id: 3, name: 'Web Development');

    test('level filter requests page 1 with the level', () async {
      await loadedState();

      await controller().filterCoursesByLevel(CourseLevel.intermediate);

      expect(repository.requests.last.page, 1);
      expect(repository.requests.last.level, CourseLevel.intermediate);
    });

    test('title and category filters are sent with the request', () async {
      await loadedState();

      await controller().filterCoursesByTitle('rails');
      expect(repository.requests.last.title, 'rails');

      await controller().filterCoursesByCategory(webCategory);
      expect(repository.requests.last.category?.id, 3);
    });

    test('filters combine across calls', () async {
      await loadedState();

      await controller().filterCoursesByTitle('rails');
      await controller().filterCoursesByCategory(webCategory);
      await controller().filterCoursesByLevel(CourseLevel.beginner);

      final lastRequest = repository.requests.last;
      expect(lastRequest.title, 'rails');
      expect(lastRequest.category?.id, 3);
      expect(lastRequest.level, CourseLevel.beginner);
    });

    test('changing a filter goes back to page 1', () async {
      succeedRequests(totalPages: 2);
      await loadedState();
      await controller().loadMore();

      await controller().filterCoursesByLevel(CourseLevel.advanced);

      expect(repository.requests.last.page, 1);
      expect(courseIds(), [1, 2]);
    });

    test('shows the loading state while the new filter is loading', () async {
      await loadedState();
      final held = repository.holdNextResponse();

      final filtering = controller().filterCoursesByLevel(CourseLevel.beginner);

      expect(state().isLoading, isTrue);
      held.complete(Result.ok(buildPage(page: 1)));
      await filtering;
      expect(state().isLoading, isFalse);
    });

    test('reset clears every filter', () async {
      await loadedState();
      await controller().filterCoursesByTitle('rails');
      await controller().filterCoursesByCategory(webCategory);
      await controller().filterCoursesByLevel(CourseLevel.beginner);

      await controller().resetFilters();

      final lastRequest = repository.requests.last;
      expect(lastRequest.title, isNull);
      expect(lastRequest.category, isNull);
      expect(lastRequest.level, isNull);
      expect(lastRequest.page, 1);
    });

    test('retry after a first-page error reloads page 1', () async {
      failNextRequests();
      await expectLater(loadedState(), throwsA(isA<HttpException>()));
      succeedRequests();

      await controller().retry();

      expect(state().requireValue.courses, isNotEmpty);
      expect(repository.requests.last.page, 1);
    });
  });

  group('stale responses', () {
    PagedResult<Course> pageWithTitle(String title) => PagedResult(
      items: [buildCourse(1, title: title)],
      meta: buildPage(page: 1).meta,
    );

    test(
      'an old filter response arriving late does not overwrite the new one',
      () async {
        await loadedState();
        final oldResponse = repository.holdNextResponse();
        final oldFilter = controller().filterCoursesByTitle('old');
        repository.onGetCourses = (request) async =>
            Result.ok(pageWithTitle('new'));
        await controller().filterCoursesByTitle('new');

        oldResponse.complete(Result.ok(pageWithTitle('old')));
        await oldFilter;

        expect(state().requireValue.courses.single.title, 'new');
      },
    );

    test(
      'a load more response arriving after a filter change is dropped',
      () async {
        succeedRequests(totalPages: 2);
        await loadedState();
        final loadMoreResponse = repository.holdNextResponse();
        final loadingMore = controller().loadMore();
        repository.onGetCourses = (request) async =>
            Result.ok(pageWithTitle('filtered'));
        await controller().filterCoursesByTitle('filtered');

        loadMoreResponse.complete(Result.ok(buildPage(page: 2, totalPages: 2)));
        await loadingMore;

        expect(state().requireValue.courses.map((c) => c.title), ['filtered']);
      },
    );
  });
}
