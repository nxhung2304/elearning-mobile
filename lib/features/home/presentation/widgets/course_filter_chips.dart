import 'package:elearning_mobile/core/theme/app_colors.dart';
import 'package:elearning_mobile/core/theme/app_decorations.dart';
import 'package:elearning_mobile/features/home/data/models/course_category.dart';
import 'package:elearning_mobile/features/home/domain/models/course_level.dart';
import 'package:flutter/material.dart';

class CourseFilterChips extends StatelessWidget {
  const CourseFilterChips({
    super.key,
    required this.selectedLevel,
    required this.selectedCategory,
    required this.onLevelPressed,
    required this.onCategoryPressed,
  });

  final CourseLevel? selectedLevel;
  final CourseCategory? selectedCategory;
  final VoidCallback onLevelPressed;
  final VoidCallback onCategoryPressed;

  static const levelLabel = 'Cấp độ';
  static const categoryLabel = 'Danh mục';

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(border: AppDecorations.bottomDivider),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          _buildMenuChip(
            label: selectedLevel?.label ?? levelLabel,
            isSelected: selectedLevel != null,
            onPressed: onLevelPressed,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: _buildMenuChip(
              label: selectedCategory?.name ?? categoryLabel,
              isSelected: selectedCategory != null,
              onPressed: onCategoryPressed,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuChip({
    required String label,
    required bool isSelected,
    required VoidCallback onPressed,
  }) {
    final contentColor = isSelected ? AppColors.paper : AppColors.ink;

    return ActionChip(
      onPressed: onPressed,
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
          const SizedBox(width: 4),
          Icon(Icons.arrow_drop_down, size: 20, color: contentColor),
        ],
      ),
      labelStyle: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: contentColor,
      ),
      backgroundColor: isSelected ? AppColors.ink : AppColors.paper,
      shape: RoundedRectangleBorder(
        borderRadius: AppDecorations.borderRadius,
        side: BorderSide(
          color: isSelected ? AppColors.ink : AppColors.paperLine,
        ),
      ),
    );
  }
}
