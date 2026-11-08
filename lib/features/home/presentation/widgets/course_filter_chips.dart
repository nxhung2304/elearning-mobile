import 'package:elearning_mobile/core/theme/app_colors.dart';
import 'package:elearning_mobile/core/theme/app_decorations.dart';
import 'package:elearning_mobile/features/home/data/models/course_category.dart';
import 'package:flutter/material.dart';

class CourseFilterChips extends StatelessWidget {
  const CourseFilterChips({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onLevelPressed,
  });

  final List<CourseCategory> categories;
  final CourseCategory selectedCategory;
  final ValueChanged<CourseCategory> onCategorySelected;
  final VoidCallback onLevelPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(border: AppDecorations.bottomDivider),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Row(
          children: [
            ActionChip(
              onPressed: onLevelPressed,
              label: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Cấp độ'),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_drop_down, size: 20, color: AppColors.ink),
                ],
              ),
              labelStyle: _labelStyle(isSelected: false),
              backgroundColor: AppColors.paper,
              shape: _shape(isSelected: false),
            ),
            Container(
              width: 1,
              height: 20,
              margin: const EdgeInsets.symmetric(horizontal: 8),
              color: AppColors.paperLine,
            ),
            ...categories.map((category) {
              final isSelected = selectedCategory.name == category.name;

              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(category.name),
                  selected: isSelected,
                  showCheckmark: false,
                  labelStyle: _labelStyle(isSelected: isSelected),
                  backgroundColor: AppColors.paper,
                  selectedColor: AppColors.ink,
                  shape: _shape(isSelected: isSelected),
                  onSelected: (_) => onCategorySelected(category),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  TextStyle _labelStyle({required bool isSelected}) {
    return TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w500,
      color: isSelected ? AppColors.paper : AppColors.ink,
    );
  }

  OutlinedBorder _shape({required bool isSelected}) {
    return RoundedRectangleBorder(
      borderRadius: AppDecorations.borderRadius,
      side: BorderSide(color: isSelected ? AppColors.ink : AppColors.paperLine),
    );
  }
}
