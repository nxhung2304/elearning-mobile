import 'package:elearning_mobile/core/result.dart';
import 'package:elearning_mobile/features/home/data/models/course_category.dart';
import 'package:elearning_mobile/features/home/data/repositories/course_repository_impl.dart';
import 'package:elearning_mobile/features/home/domain/models/course_level.dart';
import 'package:elearning_mobile/features/home/presentation/controllers/course_list_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'courses_controller.g.dart';

@riverpod
class CoursesController extends _$CoursesController {
  CourseCategory? _category;
  CourseLevel? _level;
  String? _title;
  int _page = 1;
  int _latestRequestId = 0;

  @override
  Future<CourseListState> build() async {
    return _fetchFirstPage();
  }

  Future<void> filterCoursesByTitle(String title) async {
    _title = title;

    await _reloadFirstPage();
  }

  Future<void> filterCoursesByLevel(CourseLevel? level) async {
    _level = level;

    await _reloadFirstPage();
  }

  Future<void> filterCoursesByCategory(CourseCategory? category) async {
    _category = category;

    await _reloadFirstPage();
  }

  Future<void> retry() async {
    await _reloadFirstPage();
  }

  Future<void> resetFilters() async {
    _title = null;
    _category = null;
    _level = null;

    await _reloadFirstPage();
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || current.isLoadingMore || !current.hasNextPage) {
      return;
    }
    state = AsyncData(
      current.copyWith(isLoadingMore: false, hasLoadMoreError: false),
    );

    state = AsyncData(current.copyWith(isLoadingMore: true));

    final requestId = _latestRequestId;
    final repository = ref.read(courseRepositoryProvider);
    final result = await repository.getCourses(
      title: _title,
      category: _category,
      level: _level,
      page: _page + 1,
    );
    if (requestId != _latestRequestId) return;

    switch (result) {
      case Ok(value: final pagedResult):
        _page += 1;
        state = AsyncData(
          CourseListState(
            courses: [...current.courses, ...pagedResult.items],
            isLoadingMore: false,
            hasNextPage: pagedResult.meta.page < pagedResult.meta.totalPages,
            hasLoadMoreError: false,
            hasRefreshError: false,
          ),
        );
      case Error():
        state = AsyncData(
          current.copyWith(isLoadingMore: false, hasLoadMoreError: true),
        );
    }
  }

  Future<void> _reloadFirstPage() async {
    final requestId = ++_latestRequestId;
    state = const AsyncLoading();
    final result = await AsyncValue.guard(_fetchFirstPage);
    if (requestId != _latestRequestId) return;
    state = result;
  }

  Future<CourseListState> _fetchFirstPage() async {
    _page = 1;

    final repository = ref.read(courseRepositoryProvider);
    final result = await repository.getCourses(
      title: _title,
      category: _category,
      level: _level,
      page: _page,
    );

    switch (result) {
      case Ok(value: final pagedResult):
        return CourseListState(
          courses: pagedResult.items,
          isLoadingMore: false,
          hasNextPage: pagedResult.meta.page < pagedResult.meta.totalPages,
          hasLoadMoreError: false,
          hasRefreshError: false,
        );
      case Error(error: final e):
        throw e;
    }
  }

  Future<void> onRefresh() async {
    final current = state.value;
    if (current != null) {
      state = AsyncData(current.copyWith(hasRefreshError: false));
    }

    final requestId = ++_latestRequestId;

    try {
      final newState = await _fetchFirstPage();
      if (requestId != _latestRequestId) return;
      state = AsyncData(newState);
    } catch (e, stackTrace) {
      if (requestId != _latestRequestId) return;
      if (current != null) {
        state = AsyncData(
          current.copyWith(isLoadingMore: false, hasRefreshError: true),
        );
      } else {
        state = AsyncError(e, stackTrace);
      }
    }
  }
}
