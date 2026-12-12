import 'package:material_ui/material_ui.dart';
import 'package:svipes_social_app/constants/string_const.dart';
import 'package:svipes_social_app/core/app_colors.dart';

class AppTextStyles {
  static const username = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 16,
    color: AppColors.white,
  );

  static const meta = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w400,
    fontSize: 12,
    color: AppColors.white80,
  );

  static const storyLabel = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 13,
    color: AppColors.white,
  );

  static const tabLabel = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 9.5,
    color: AppColors.white,
    letterSpacing: 0.14,
  );

  static const tabLabelInactive = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w400,
    fontSize: 9.5,
    color: AppColors.inactiveTab,
    letterSpacing: 0.14,
  );

  static const actionCount = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 12,
    color: AppColors.white,
  );

  static const reelUsername = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 16,
    color: AppColors.white,
  );

  static const reelCaption = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 14,
    color: AppColors.white,
    height: 1.3,
  );

  static const follow = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w700,
    fontSize: 12,
    color: AppColors.white,
  );

  static const orderChip = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 10,
    color: AppColors.orderGold,
    letterSpacing: 0.14,
  );

  static const music = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w400,
    fontSize: 14,
    color: AppColors.white80,
  );

  static const sheetAction = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 12,
    color: AppColors.white,
  );

  static const screenTitle = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 20,
    color: AppColors.white,
  );
}
