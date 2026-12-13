import 'package:elearning_mobile/features/home/data/models/course.dart';

class CourseListState {
  final List<Course> courses;
  final bool isLoadingMore;
  final bool hasNextPage;
  final bool hasLoadMoreError;
  final bool hasRefreshError;

  CourseListState({
    required this.courses,
    required this.isLoadingMore,
    required this.hasNextPage,
    required this.hasLoadMoreError,
    required this.hasRefreshError,
  });

  CourseListState copyWith({
    List<Course>? courses,
    bool? isLoadingMore,
    bool? hasNextPage,
    bool? hasLoadMoreError,
    bool? hasRefreshError,
  }) {
    return CourseListState(
      courses: courses ?? this.courses,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasNextPage: hasNextPage ?? this.hasNextPage,
      hasLoadMoreError: hasLoadMoreError ?? this.hasLoadMoreError,
      hasRefreshError: hasRefreshError ?? this.hasRefreshError,
    );
  }

  bool get hasMore => hasNextPage && !isLoadingMore && !hasLoadMoreError;
}
