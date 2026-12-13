import 'package:elearning_mobile/core/theme/app_colors.dart';
import 'package:elearning_mobile/features/home/data/models/course_category.dart';
import 'package:elearning_mobile/features/home/presentation/widgets/filter_option_tile.dart';
import 'package:flutter/material.dart';

class CourseCategoryBottomSheet extends StatelessWidget {
  const CourseCategoryBottomSheet({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final List<CourseCategory> categories;
  final CourseCategory? selectedCategory;
  final ValueChanged<CourseCategory?> onCategorySelected;

  static const allCategoriesLabel = 'Tất cả danh mục';

  static void show(
    BuildContext context, {
    required List<CourseCategory> categories,
    required ValueNotifier<CourseCategory?> selectedCategory,
    required ValueChanged<CourseCategory?> onCategorySelected,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.paper,
      barrierColor: AppColors.ink.withValues(alpha: 0.45),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.8,
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return ValueListenableBuilder<CourseCategory?>(
          valueListenable: selectedCategory,
          builder: (context, currentCategory, child) {
            return CourseCategoryBottomSheet(
              categories: categories,
              selectedCategory: currentCategory,
              onCategorySelected: onCategorySelected,
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final options = <CourseCategory?>[null, ...categories];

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
                'Danh mục',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
            ),
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: options.length,
                itemBuilder: (context, index) {
                  final category = options[index];

                  return FilterOptionTile(
                    label: category?.name ?? allCategoriesLabel,
                    isSelected: category?.id == selectedCategory?.id,
                    showDivider: index != options.length - 1,
                    onTap: () => onCategorySelected(category),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
