import 'package:elearning_mobile/features/home/presentation/widgets/course_list_item_skeleton.dart';
import 'package:elearning_mobile/features/home/presentation/widgets/course_list_sliver.dart';
import 'package:flutter/material.dart';

class CourseListLoadingSliver extends StatelessWidget {
  const CourseListLoadingSliver({super.key});

  static const _skeletonItemCount = 6;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: CourseListSliver.listPadding,
      sliver: SliverList.builder(
        itemCount: _skeletonItemCount,
        itemBuilder: (_, _) => const CourseListItemSkeleton(),
      ),
    );
  }
}
