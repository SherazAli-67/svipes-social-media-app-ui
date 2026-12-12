import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:svipes_social_app/constants/string_const.dart';
import 'package:svipes_social_app/core/app_colors.dart';
import 'package:svipes_social_app/core/app_textstyles.dart';
import 'package:svipes_social_app/core/asset_res.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onAddTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.onAddTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.black,
        border: Border(top: BorderSide(color: AppColors.tabBorder, width: 0.3)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: .symmetric(horizontal: 28, vertical: 10),
          child: Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              _buildTab(index: 0, icon: AssetRes.icHome, label: StringConst.home),
              _buildTab(index: 1, icon: AssetRes.icShop, label: StringConst.shop),
              GestureDetector(
                onTap: onAddTap,
                child: Padding(
                  padding: .symmetric(horizontal: 4, vertical: 2),
                  child: SvgPicture.asset(AssetRes.icNavAdd),
                ),
              ),
              _buildTab(index: 2, icon: AssetRes.icDiscover, label: StringConst.discover),
              _buildTab(index: 3, icon: AssetRes.icMe, label: StringConst.me),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab({required int index, required String icon, required String label}) {
    final isActive = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: .opaque,
      child: Column(
        mainAxisSize: .min,
        spacing: 5,
        children: [
          Opacity(
            opacity: isActive ? 1 : 0.8,
            child: SvgPicture.asset(
              icon,
              colorFilter: isActive ? null : .mode(AppColors.inactiveTab, .srcIn),
            ),
          ),
          Text(label, style: isActive ? AppTextStyles.tabLabel : AppTextStyles.tabLabelInactive),
        ],
      ),
    );
  }
}
