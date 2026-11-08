import 'package:elearning_mobile/features/home/presentation/widgets/course_list_message.dart';
import 'package:flutter/material.dart';

class CourseListMessageSliver extends StatelessWidget {
  const CourseListMessageSliver.error({
    super.key,
    required this.onActionPressed,
  }) : title = 'Không tải được khoá học',
       message = 'Kiểm tra kết nối mạng rồi thử lại.',
       actionLabel = 'Thử lại';

  const CourseListMessageSliver.empty({
    super.key,
    required this.onActionPressed,
  }) : title = 'Chưa có khoá học',
       message = 'Các khoá học mới sẽ xuất hiện ở đây khi được xuất bản.',
       actionLabel = 'Tải lại';

  const CourseListMessageSliver.noResults({
    super.key,
    required this.onActionPressed,
  }) : title = 'Không tìm thấy khoá học',
       message = 'Thử đổi từ khoá hoặc bỏ bớt bộ lọc.',
       actionLabel = 'Xoá bộ lọc';

  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onActionPressed;

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: CourseListMessage(
        title: title,
        message: message,
        actionLabel: actionLabel,
        onActionPressed: onActionPressed,
      ),
    );
  }
}
