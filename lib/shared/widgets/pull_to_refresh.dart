import 'package:elearning_mobile/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class PullToRefresh extends StatelessWidget {
  final Widget child;
  final Future<void> Function() onRefresh;
  final GlobalKey<RefreshIndicatorState>? refreshKey;

  final double _displacement = 40.0;

  const PullToRefresh({
    super.key,
    required this.child,
    required this.onRefresh,
    this.refreshKey,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      key: refreshKey,
      onRefresh: onRefresh,
      color: AppColors.ink,
      backgroundColor: AppColors.paper,
      strokeWidth: 3,
      elevation: 0,
      displacement: _displacement,
      child: child,
    );
  }
}
