import 'package:elearning_mobile/app/logger/app_logger.dart';
import 'package:elearning_mobile/core/theme/app_colors.dart';
import 'package:elearning_mobile/features/home/data/models/course_category.dart';
import 'package:elearning_mobile/features/home/domain/models/course_level.dart';
import 'package:elearning_mobile/features/home/presentation/controllers/course_categories_provider.dart';
import 'package:elearning_mobile/features/home/presentation/controllers/courses_controller.dart';
import 'package:elearning_mobile/features/home/presentation/widgets/course_filter_chips.dart';
import 'package:elearning_mobile/features/home/presentation/widgets/course_level_bottom_sheet.dart';
import 'package:elearning_mobile/features/home/presentation/widgets/course_list_loading_sliver.dart';
import 'package:elearning_mobile/features/home/presentation/widgets/course_list_message_sliver.dart';
import 'package:elearning_mobile/features/home/presentation/widgets/course_list_sliver.dart';
import 'package:elearning_mobile/features/home/presentation/widgets/home_header.dart';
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

  static final CourseCategory _allCategory = CourseCategory(
    id: 0,
    name: 'Tất cả',
  );

  CourseCategory _selectedCategory = _allCategory;

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(courseCategoriesProvider).value ?? [];
    final coursesState = ref.watch(coursesControllerProvider);
    final hasActiveFilter =
        searchController.text.isNotEmpty ||
        _selectedCategory != _allCategory ||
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

            // Filter cateogry chips
            CourseFilterChips(
              categories: [_allCategory, ...categories],
              selectedCategory: _selectedCategory,
              onCategorySelected: (category) {
                setState(() {
                  _selectedCategory = category;
                  AppLogger.info('Selected category: ${category.name}');
                  ref
                      .read(coursesControllerProvider.notifier)
                      .filterCoursesByCategory(
                        category == _allCategory ? null : category,
                      );
                });
              },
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
            ),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  coursesState.when(
                    skipLoadingOnRefresh: false,
                    loading: () => const CourseListLoadingSliver(),
                    error: (_, _) => CourseListMessageSliver.error(
                      onActionPressed: () {
                        AppLogger.info('Retrying courses...');
                        ref.read(coursesControllerProvider.notifier).retry();
                      },
                    ),
                    data: (courses) {
                      if (courses.isNotEmpty) {
                        return CourseListSliver(courses: courses);
                      }
                      if (hasActiveFilter) {
                        return CourseListMessageSliver.noResults(
                          onActionPressed: () {
                            AppLogger.info('Clear filters pressed');
                            setState(() {
                              searchController.clear();
                              _selectedCategory = _allCategory;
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

                  // Loading more
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
