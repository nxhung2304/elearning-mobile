import 'package:elearning_mobile/core/theme/app_colors.dart';
import 'package:elearning_mobile/core/theme/app_decorations.dart';
import 'package:flutter/material.dart';

class CourseSearchBar extends StatelessWidget {
  final TextEditingController controller;

  const CourseSearchBar({
    super.key,
    required this.controller,
    this.onChanged,
    this.onCleared,
    this.onSubmitted,
  });
  final ValueChanged<String>? onChanged;
  final VoidCallback? onCleared;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, child) =>
          _buildTextField(hasText: value.text.isNotEmpty),
    );
  }

  Widget _buildTextField({required bool hasText}) {
    return TextField(
      onChanged: onChanged,
      onSubmitted: (value) {
        onSubmitted?.call(value);
      },
      textInputAction: TextInputAction.search,
      controller: controller,
      style: const TextStyle(fontSize: 15, color: AppColors.ink),
      decoration: InputDecoration(
        hintText: 'Tìm khoá học',
        hintStyle: const TextStyle(fontSize: 15, color: AppColors.inkSoft),
        prefixIcon: const Icon(Icons.search, color: AppColors.inkSoft),
        suffixIcon: hasText ? _buildClearButton() : null,
        isDense: true,
        constraints: const BoxConstraints(minHeight: 48),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 14,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppDecorations.borderRadius,
          borderSide: const BorderSide(color: AppColors.paperLine, width: 1.4),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppDecorations.borderRadius,
          borderSide: const BorderSide(color: AppColors.ink, width: 2),
        ),
      ),
    );
  }

  Widget _buildClearButton() {
    return TextButton(
      onPressed: () {
        controller.clear();
        onCleared?.call();
      },
      style: TextButton.styleFrom(
        foregroundColor: AppColors.ink,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        minimumSize: const Size(48, 48),
        textStyle: const TextStyle(fontSize: 13),
      ),
      child: const Text('Xoá'),
    );
  }
}
