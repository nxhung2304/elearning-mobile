import 'package:elearning_mobile/core/theme/app_colors.dart';
import 'package:elearning_mobile/core/theme/app_decorations.dart';
import 'package:elearning_mobile/features/home/data/models/course.dart';
import 'package:elearning_mobile/features/home/domain/models/course_level.dart';
import 'package:flutter/material.dart';

class CourseListItem extends StatelessWidget {
  const CourseListItem({super.key, required this.course});

  final Course course;

  static const _secondaryTextStyle = TextStyle(
    fontSize: 12.5,
    color: AppColors.inkSoft,
  );

  @override
  Widget build(BuildContext context) {
    final level = CourseLevel.values.asNameMap()[course.level];
    final teacherName = course.teacher.name ?? 'Chưa có tên giáo viên';
    final isFree = course.price == 0;

    return Container(
      constraints: const BoxConstraints(minHeight: 88),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(border: AppDecorations.bottomDivider),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildThumbnail(),
          const SizedBox(width: 12),
          Expanded(
            child: _buildInfo(
              level: level,
              teacherName: teacherName,
              isFree: isFree,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfo({
    required CourseLevel? level,
    required String teacherName,
    required bool isFree,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          course.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            height: 1.3,
            color: AppColors.ink,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          '$teacherName · ${course.category.name}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: _secondaryTextStyle,
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Text(
              '${level?.label ?? course.level} · ${course.totalLessons} bài học',
              style: _secondaryTextStyle,
            ),
            const Spacer(),
            Text(
              isFree ? 'Free' : course.price.toStringAsFixed(2),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isFree ? AppColors.teal : AppColors.ink,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildThumbnail() {
    return Container(
      width: 64,
      height: 64,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Color.alphaBlend(
          AppColors.paperLine.withValues(alpha: 0.5),
          AppColors.paper,
        ),
        borderRadius: AppDecorations.borderRadius,
      ),
      child: Text(
        course.title.isEmpty ? '' : course.title[0].toUpperCase(),
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
      ),
    );
  }
}
