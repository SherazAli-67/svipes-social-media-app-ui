import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:svipes_social_app/constants/number_constant.dart';
import 'package:svipes_social_app/constants/string_const.dart';
import 'package:svipes_social_app/core/app_colors.dart';
import 'package:svipes_social_app/core/app_textstyles.dart';
import 'package:svipes_social_app/core/asset_res.dart';
import 'package:svipes_social_app/core/models/reel_model.dart';
import 'package:svipes_social_app/presentation/providers/reels_provider.dart';

class ReelsScreen extends StatelessWidget {
  const ReelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ReelsProvider(),
      child: const _ReelsView(),
    );
  }
}

class _ReelsView extends StatelessWidget {
  const _ReelsView();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ReelsProvider>();

    return Scaffold(
      backgroundColor: AppColors.black,
      body: PageView.builder(
        scrollDirection: .vertical,
        itemCount: provider.reels.length,
        onPageChanged: (index) => context.read<ReelsProvider>().setCurrentIndex(index),
        itemBuilder: (context, index) => _buildReelPage(context, provider.reels[index], index),
      ),
    );
  }

  Widget _buildReelPage(BuildContext context, ReelModel reel, int index) {
    return Stack(
      fit: .expand,
      children: [
        Image.asset(reel.media, fit: .cover),
        SafeArea(
          child: Column(
            children: [
              Padding(
                padding: .symmetric(vertical: 8),
                child: GestureDetector(
                  onTap: () => context.pop(),
                  child: Row(
                    mainAxisAlignment: .center,
                    spacing: 4,
                    children: [
                      SvgPicture.asset(AssetRes.icLogo),
                      Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.white, size: 20),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding: .fromLTRB(NumberConstant.horizontalPadding, 0, 12, 12),
                child: Row(
                  crossAxisAlignment: .end,
                  children: [
                    Expanded(child: _buildReelInfo(context, reel, index)),
                    _buildActionColumn(context, reel, index),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildReelInfo(BuildContext context, ReelModel reel, int index) {
    final isFollowing = context.watch<ReelsProvider>().isFollowing(index);

    return Column(
      crossAxisAlignment: .start,
      spacing: 10,
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.orderChipBg,
            borderRadius: .circular(8),
          ),
          padding: .symmetric(horizontal: 10, vertical: 8),
          child: Row(
            mainAxisSize: .min,
            spacing: 6,
            children: [
              SvgPicture.asset(AssetRes.icOrderShop),
              Text(reel.orderLabel, style: AppTextStyles.orderChip),
            ],
          ),
        ),
        Row(
          spacing: 8,
          children: [
            Text(reel.username, style: AppTextStyles.reelUsername),
            Container(
              width: 4,
              height: 4,
              decoration: BoxDecoration(color: AppColors.white, shape: .circle),
            ),
            GestureDetector(
              onTap: () => context.read<ReelsProvider>().toggleFollow(index),
              child: Text(
                isFollowing ? StringConst.follow : StringConst.follow,
                style: AppTextStyles.follow,
              ),
            ),
          ],
        ),
        Text(reel.caption, style: AppTextStyles.reelCaption),
        Row(
          spacing: 8,
          children: [
            SvgPicture.asset(AssetRes.icMusic),
            Flexible(child: Text(reel.musicTitle, style: AppTextStyles.music, overflow: .ellipsis)),
          ],
        ),
      ],
    );
  }

  Widget _buildActionColumn(BuildContext context, ReelModel reel, int index) {
    return Column(
      spacing: NumberConstant.actionColumnSpacing,
      children: [
        ClipOval(
          child: Image.asset(reel.avatar, width: 44, height: 44, fit: .cover),
        ),
        GestureDetector(
          onTap: () => context.read<ReelsProvider>().toggleLike(index),
          child: Column(
            spacing: 4,
            children: [
              Padding(
                padding: .all(4),
                child: SvgPicture.asset(AssetRes.icReelLike),
              ),
              Text(reel.likes, style: AppTextStyles.actionCount),
            ],
          ),
        ),
        Column(
          spacing: 4,
          children: [
            Padding(
              padding: .all(4),
              child: SvgPicture.asset(AssetRes.icReelComment),
            ),
            Text(reel.comments, style: AppTextStyles.actionCount),
          ],
        ),
        GestureDetector(
          onTap: () => _showMoreSheet(context),
          child: Column(
            spacing: 4,
            children: [
              Padding(
                padding: .all(4),
                child: SvgPicture.asset(AssetRes.icMore),
              ),
              Text(StringConst.more, style: AppTextStyles.actionCount),
            ],
          ),
        ),
        Stack(
          alignment: .center,
          children: [
            Image.asset(AssetRes.reelDisc, width: 46, height: 46),
            Image.asset(AssetRes.reelDiscInner, width: 26, height: 26),
          ],
        ),
      ],
    );
  }

  void _showMoreSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0x00000000),
      builder: (_) => Container(
        decoration: BoxDecoration(
          color: AppColors.headerBg,
          borderRadius: .vertical(top: Radius.circular(NumberConstant.moreSheetRadius)),
        ),
        padding: .symmetric(vertical: 42),
        child: SafeArea(
          top: false,
          child: Row(
            mainAxisAlignment: .spaceEvenly,
            children: [
              _buildSheetAction(icon: AssetRes.icSheetShare, label: StringConst.share),
              _buildSheetAction(icon: AssetRes.icSheetSave, label: StringConst.save),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSheetAction({required String icon, required String label}) {
    return Column(
      mainAxisSize: .min,
      spacing: 8,
      children: [
        SvgPicture.asset(icon),
        Text(label, style: AppTextStyles.sheetAction),
      ],
    );
  }
}
