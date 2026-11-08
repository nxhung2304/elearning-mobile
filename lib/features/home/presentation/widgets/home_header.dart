import 'package:elearning_mobile/core/theme/app_colors.dart';
import 'package:elearning_mobile/features/home/presentation/widgets/course_search_bar.dart';
import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.searchController,
    this.onSearchChanged,
    this.onSearchCleared,
    this.onSearchSubmitted,
  });

  final TextEditingController searchController;
  final ValueChanged<String>? onSearchChanged;
  final VoidCallback? onSearchCleared;
  final ValueChanged<String>? onSearchSubmitted;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Khoá học',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 12),
          CourseSearchBar(
            controller: searchController,
            onChanged: onSearchChanged,
            onCleared: onSearchCleared,
            onSubmitted: onSearchSubmitted,
          ),
        ],
      ),
    );
  }
}
