import 'package:elearning_mobile/app/logger/app_logger.dart';
import 'package:elearning_mobile/core/theme/app_colors.dart';
import 'package:elearning_mobile/core/theme/app_decorations.dart';
import 'package:elearning_mobile/features/home/data/models/course_category.dart';
import 'package:elearning_mobile/features/home/domain/models/course_level.dart';
import 'package:elearning_mobile/features/home/presentation/controllers/course_categories_provider.dart';
import 'package:elearning_mobile/features/home/presentation/controllers/courses_controller.dart';
import 'package:elearning_mobile/features/home/presentation/widgets/course_category_bottom_sheet.dart';
import 'package:elearning_mobile/features/home/presentation/widgets/course_filter_chips.dart';
import 'package:elearning_mobile/features/home/presentation/widgets/course_level_bottom_sheet.dart';
import 'package:elearning_mobile/features/home/presentation/widgets/course_list_loading_sliver.dart';
import 'package:elearning_mobile/features/home/presentation/widgets/course_list_message_sliver.dart';
import 'package:elearning_mobile/features/home/presentation/widgets/course_list_sliver.dart';
import 'package:elearning_mobile/features/home/presentation/widgets/home_header.dart';
import 'package:elearning_mobile/shared/widgets/pull_to_refresh.dart';
import 'package:elearning_mobile/shared/widgets/infinite_scroll.dart';
import 'package:elearning_mobile/shared/widgets/load_more_sliver.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController searchController = TextEditingController();

  final ValueNotifier<CourseLevel?> selectedLevel = ValueNotifier<CourseLevel?>(
    null,
  );

  final ValueNotifier<CourseCategory?> selectedCategory =
      ValueNotifier<CourseCategory?>(null);

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(courseCategoriesProvider).value ?? [];
    final coursesState = ref.watch(coursesControllerProvider);
    ref.listen(coursesControllerProvider, (previous, next) {
      final hadRefreshError = previous?.value?.hasRefreshError ?? false;
      final hasRefreshError = next.value?.hasRefreshError ?? false;
      if (hasRefreshError && !hadRefreshError) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              backgroundColor: AppColors.ink,
              elevation: 0,
              shape: const RoundedRectangleBorder(
                borderRadius: AppDecorations.borderRadius,
              ),
              content: const Text(
                'Không làm mới được. Kiểm tra mạng rồi thử lại.',
                style: TextStyle(color: AppColors.paper, fontSize: 14),
              ),
              action: SnackBarAction(
                label: 'Thử lại',
                textColor: AppColors.highlighter,
                onPressed: () {
                  AppLogger.info('Retrying refresh...');
                  ref.read(coursesControllerProvider.notifier).onRefresh();
                },
              ),
            ),
          );
      }
    });
    final hasActiveFilter =
        searchController.text.isNotEmpty ||
        selectedCategory.value != null ||
        selectedLevel.value != null;

    return Scaffold(
      backgroundColor: AppColors.paper,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search
            HomeHeader(
              searchController: searchController,
              onSearchChanged: (value) {
                AppLogger.info('Search input: $value');
                ref
                    .read(coursesControllerProvider.notifier)
                    .filterCoursesByTitle(value);
              },
              onSearchCleared: () {
                AppLogger.info('Search cleared');
                ref
                    .read(coursesControllerProvider.notifier)
                    .filterCoursesByTitle('');
              },
              onSearchSubmitted: (value) {
                AppLogger.info('Search submitted: $value');
                ref
                    .read(coursesControllerProvider.notifier)
                    .filterCoursesByTitle(value);
              },
            ),

            CourseFilterChips(
              selectedLevel: selectedLevel.value,
              selectedCategory: selectedCategory.value,
              onLevelPressed: () {
                CourseLevelBottomSheet.show(
                  context,
                  selectedLevel: selectedLevel,
                  onLevelSelected: (level) {
                    selectedLevel.value = level;
                    AppLogger.info(
                      'Selected level: ${level?.label ?? CourseLevelBottomSheet.allLevelsLabel}',
                    );
                    ref
                        .read(coursesControllerProvider.notifier)
                        .filterCoursesByLevel(level);
                  },
                );
              },
              onCategoryPressed: () {
                CourseCategoryBottomSheet.show(
                  context,
                  categories: categories,
                  selectedCategory: selectedCategory,
                  onCategorySelected: (category) {
                    selectedCategory.value = category;
                    AppLogger.info(
                      'Selected category: ${category?.name ?? CourseCategoryBottomSheet.allCategoriesLabel}',
                    );
                    ref
                        .read(coursesControllerProvider.notifier)
                        .filterCoursesByCategory(category);
                  },
                );
              },
            ),
            Expanded(
              child: PullToRefresh(
                onRefresh: () async {
                  AppLogger.info('Refreshing courses...');
                  await ref
                      .read(coursesControllerProvider.notifier)
                      .onRefresh();
                },
                child: InfiniteScroll(
                  onLoadMore: () {
                    AppLogger.info('Loading more courses...');
                    ref.read(coursesControllerProvider.notifier).loadMore();
                  },
                  isLoading: coursesState.value?.isLoadingMore ?? false,
                  hasMore: coursesState.value?.hasMore ?? false,
                  child: CustomScrollView(
                    slivers: [
                      coursesState.when(
                        skipLoadingOnRefresh: false,
                        loading: () => const CourseListLoadingSliver(),
                        error: (_, _) => CourseListMessageSliver.error(
                          onActionPressed: () {
                            AppLogger.info('Retrying courses...');
                            ref
                                .read(coursesControllerProvider.notifier)
                                .retry();
                          },
                        ),
                        data: (listState) {
                          if (listState.courses.isNotEmpty) {
                            return CourseListSliver(courses: listState.courses);
                          }
                          if (hasActiveFilter) {
                            return CourseListMessageSliver.noResults(
                              onActionPressed: () {
                                AppLogger.info('Clear filters pressed');
                                setState(() {
                                  searchController.clear();
                                  selectedCategory.value = null;
                                  selectedLevel.value = null;
                                });
                                ref
                                    .read(coursesControllerProvider.notifier)
                                    .resetFilters();
                              },
                            );
                          }
                          return CourseListMessageSliver.empty(
                            onActionPressed: () {
                              AppLogger.info('Reloading courses...');
                              ref.invalidate(coursesControllerProvider);
                            },
                          );
                        },
                      ),
                      LoadMoreSliver(
                        isLoading: coursesState.value?.isLoadingMore ?? false,
                        hasError: coursesState.value?.hasLoadMoreError ?? false,
                        onRetry: () {
                          AppLogger.info('Retrying load more...');
                          ref
                              .read(coursesControllerProvider.notifier)
                              .loadMore();
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
