import 'package:flutter/material.dart';

class InfiniteScroll extends StatelessWidget {
  final Widget child;
  final VoidCallback onLoadMore;
  final bool isLoading;
  final bool hasMore;
  final double triggerThreshold;

  const InfiniteScroll({
    super.key,
    required this.child,
    required this.onLoadMore,
    required this.isLoading,
    this.hasMore = true,
    this.triggerThreshold = 200.0, // Trigger 200px before the bottom
  });

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (ScrollNotification scrollInfo) {
        // Ignore horizontal scrolling if you only want vertical pagination
        if (scrollInfo.metrics.axis != Axis.vertical) return false;

        // Check if we are near the bottom, not currently loading, and have more data
        if (!isLoading &&
            hasMore &&
            scrollInfo.metrics.pixels >=
                scrollInfo.metrics.maxScrollExtent - triggerThreshold) {
          onLoadMore();
        }
        return false; // Allow the notification to continue bubbling up
      },
      child: child,
    );
  }
}
