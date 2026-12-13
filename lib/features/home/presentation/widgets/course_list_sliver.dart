import 'package:elearning_mobile/core/theme/app_colors.dart';
import 'package:elearning_mobile/features/home/data/models/course.dart';
import 'package:elearning_mobile/features/home/presentation/widgets/course_list_item.dart';
import 'package:flutter/material.dart';

class CourseListSliver extends StatelessWidget {
  const CourseListSliver({super.key, required this.courses});

  final List<Course> courses;

  static const listPadding = EdgeInsets.fromLTRB(20, 0, 20, 24);
  static const _totalCountMinHeight = 40.0;
  static const _totalCountTextStyle = TextStyle(
    fontSize: 12.5,
    color: AppColors.inkSoft,
  );

  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverToBoxAdapter(
            child: Container(
              constraints: const BoxConstraints(
                minHeight: _totalCountMinHeight,
              ),
              alignment: Alignment.centerLeft,
              child: Text(
                '${courses.length} khoá học',
                style: _totalCountTextStyle,
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: listPadding,
          sliver: SliverList.builder(
            itemCount: courses.length,
            itemBuilder: (context, index) {
              return CourseListItem(course: courses[index]);
            },
          ),
        ),
      ],
    );
  }
}
