import 'package:elearning_mobile/core/theme/app_decorations.dart';
import 'package:elearning_mobile/shared/widgets/loading/skeleton_box.dart';
import 'package:flutter/material.dart';

class CourseListItemSkeleton extends StatelessWidget {
  const CourseListItemSkeleton({super.key});

  static const _lineWidthFactors = [0.9, 0.6, 0.4];

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 88),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(border: AppDecorations.bottomDivider),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SkeletonBox(
            width: 64,
            height: 64,
            borderRadius: AppDecorations.borderRadius,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _lineWidthFactors.map(_buildLine).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLine(double widthFactor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: FractionallySizedBox(
        widthFactor: widthFactor,
        child: const SkeletonBox(height: 10),
      ),
    );
  }
}
