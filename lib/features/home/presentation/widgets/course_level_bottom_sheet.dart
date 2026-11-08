import 'package:elearning_mobile/core/theme/app_colors.dart';
import 'package:elearning_mobile/core/theme/app_decorations.dart';
import 'package:elearning_mobile/features/home/domain/models/course_level.dart';
import 'package:flutter/material.dart';

class CourseLevelBottomSheet extends StatelessWidget {
  const CourseLevelBottomSheet({
    super.key,
    required this.selectedLevel,
    required this.onLevelSelected,
  });

  final CourseLevel? selectedLevel;
  final ValueChanged<CourseLevel?> onLevelSelected;

  static const allLevelsLabel = 'Tất cả cấp độ';

  static const _levelOptions = <CourseLevel?>[null, ...CourseLevel.values];

  static void show(
    BuildContext context, {
    required ValueNotifier<CourseLevel?> selectedLevel,
    required ValueChanged<CourseLevel?> onLevelSelected,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.paper,
      barrierColor: AppColors.ink.withValues(alpha: 0.45),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return ValueListenableBuilder<CourseLevel?>(
          valueListenable: selectedLevel,
          builder: (context, currentLevel, child) {
            return CourseLevelBottomSheet(
              selectedLevel: currentLevel,
              onLevelSelected: onLevelSelected,
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 32,
                height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: AppColors.paperLine,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(bottom: 4),
              child: Text(
                'Cấp độ',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
            ),
            ..._levelOptions.map(_buildOption),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(CourseLevel? level) {
    final isSelected = level == selectedLevel;
    final isLastOption = level == _levelOptions.last;

    return InkWell(
      onTap: () => onLevelSelected(level),
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          border: isLastOption ? null : AppDecorations.bottomDivider,
        ),
        child: Row(
          children: [
            _buildRadio(isSelected: isSelected),
            const SizedBox(width: 14),
            Text(
              level?.label ?? allLevelsLabel,
              style: TextStyle(
                fontSize: 15,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRadio({required bool isSelected}) {
    return Container(
      width: 20,
      height: 20,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? AppColors.ink : AppColors.inkSoft,
          width: 1.8,
        ),
      ),
      child: isSelected
          ? const DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.ink,
              ),
            )
          : null,
    );
  }
}
