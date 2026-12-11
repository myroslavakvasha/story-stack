import 'package:flutter/material.dart';
import 'package:story_stack/presentation/core/style/colors.dart';

class AppTextStyles {
  const AppTextStyles._();

  static const titleTextStyle = TextStyle(
    color: AppColors.textColor,
    fontSize: 32,
  );

  static const emptyStateTitleTextStyle = TextStyle(
    color: AppColors.textColor,
    fontSize: 20,
    fontFamily: 'ChakraPetch',
    fontWeight: FontWeight.bold,
  );

  static const emptyStateSubtitleTextStyle = TextStyle(
    color: AppColors.secondaryColor,
    fontSize: 14,
    fontFamily: 'ChakraPetch',
  );
}
