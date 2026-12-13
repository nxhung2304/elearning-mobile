import 'package:elearning_mobile/core/theme/app_colors.dart';
import 'package:elearning_mobile/core/theme/app_decorations.dart';
import 'package:flutter/material.dart';

class LoadMoreSliver extends StatelessWidget {
  const LoadMoreSliver({
    super.key,
    required this.isLoading,
    required this.hasError,
    required this.onRetry,
  });

  final bool isLoading;
  final bool hasError;
  final VoidCallback onRetry;

  static const _verticalPadding = 16.0;
  static const _indicatorSize = 24.0;
  static const _indicatorStrokeWidth = 3.0;
  static const _errorPadding = EdgeInsets.fromLTRB(20, 20, 20, 28);
  static const _errorSpacing = 12.0;
  static const _retryButtonHeight = 40.0;
  static const _retryIconSize = 18.0;
  static const _retryBorderWidth = 1.4;
  static const _errorTextStyle = TextStyle(
    fontSize: 13,
    color: AppColors.inkSoft,
  );
  static const _retryTextStyle = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w500,
  );

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: _verticalPadding),
          child: Center(
            child: SizedBox(
              width: _indicatorSize,
              height: _indicatorSize,
              child: CircularProgressIndicator(
                strokeWidth: _indicatorStrokeWidth,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.ink),
              ),
            ),
          ),
        ),
      );
    }

    if (hasError) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: _errorPadding,
          child: Column(
            children: [
              const Text('Không tải thêm được.', style: _errorTextStyle),
              const SizedBox(height: _errorSpacing),
              OutlinedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh, size: _retryIconSize),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, _retryButtonHeight),
                  tapTargetSize: MaterialTapTargetSize.padded,
                  foregroundColor: AppColors.ink,
                  side: const BorderSide(
                    color: AppColors.ink,
                    width: _retryBorderWidth,
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius: AppDecorations.borderRadius,
                  ),
                  textStyle: _retryTextStyle,
                ),
                label: const Text('Thử lại'),
              ),
            ],
          ),
        ),
      );
    }

    return const SliverToBoxAdapter(child: SizedBox.shrink());
  }
}
