import 'package:elearning_mobile/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppDecorations {
  AppDecorations._();

  static const BorderRadius borderRadius = BorderRadius.all(Radius.circular(4));

  static const Border bottomDivider = Border(
    bottom: BorderSide(color: AppColors.paperLine),
  );
}
