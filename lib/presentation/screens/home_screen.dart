import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:svipes_social_app/constants/number_constant.dart';
import 'package:svipes_social_app/core/app_colors.dart';
import 'package:svipes_social_app/core/app_data.dart';
import 'package:svipes_social_app/core/app_textstyles.dart';
import 'package:svipes_social_app/core/asset_res.dart';
import 'package:svipes_social_app/core/models/post_model.dart';
import 'package:svipes_social_app/core/models/story_model.dart';
import 'package:svipes_social_app/presentation/providers/home_provider.dart';
import 'package:svipes_social_app/presentation/widgets/gradient_avatar.dart';
import 'package:svipes_social_app/routing/router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeProvider(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: ListView.separated(
                padding: .fromLTRB(NumberConstant.horizontalPadding, NumberConstant.feedSpacing, NumberConstant.horizontalPadding, 24),
                itemCount: context.watch<HomeProvider>().posts.length,
                separatorBuilder: (_, _) => const SizedBox(height: NumberConstant.feedSpacing),
                itemBuilder: (context, index) => _buildPostCard(context, index),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.headerBg,
        borderRadius: .vertical(bottom: Radius.circular(NumberConstant.headerBottomRadius)),
      ),
      child: Padding(
        padding: .fromLTRB(NumberConstant.horizontalPadding, 12, NumberConstant.horizontalPadding, 16),
        child: Column(
          spacing: NumberConstant.headerContentSpacing,
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [Row(
                    spacing: 4,
                    children: [
                      SvgPicture.asset(AssetRes.icLogo),
                      Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.white, size: 20),
                    ],
                  ),
                _buildNotificationPill(),
              ],
            ),
            _buildStoriesRow(),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationPill() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white0F,
        borderRadius: .circular(26),
      ),
      padding: .symmetric(horizontal: 6, vertical: 4),
      child: Row(
        mainAxisSize: .min,
        children: [
          Padding(
            padding: .symmetric(horizontal: 14, vertical: 10),
            child: SvgPicture.asset(AssetRes.icNotification),
          ),
          Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: .circular(26),
            ),
            padding: .symmetric(horizontal: 18, vertical: 10),
            child: SvgPicture.asset(AssetRes.icMessage),
          ),
        ],
      ),
    );
  }

  Widget _buildStoriesRow() {
    return SizedBox(
      height: 110,
      child: ListView.separated(
        scrollDirection: .horizontal,
        itemCount: AppData.stories.length,
        separatorBuilder: (_, _) => const SizedBox(width: NumberConstant.storyGap),
        itemBuilder: (context, index) => _buildStoryItem(AppData.stories[index]),
      ),
    );
  }

  Widget _buildStoryItem(StoryModel story) {
    return Column(
      spacing: NumberConstant.storiesLabelSpacing,
      children: [
        story.isAddStory
            ? Container(
                decoration: BoxDecoration(
                  shape: .circle,
                  border: .all(color: AppColors.white33, width: NumberConstant.storyBorderWidth),
                ),
                padding: .all(7),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.white1A,
                    shape: .circle,
                  ),
                  padding: .symmetric(horizontal: 18, vertical: 18),
                  child: SvgPicture.asset(AssetRes.icAdd),
                ),
              )
            : GradientAvatar(image: story.image!, size: 64),
        Text(story.name, style: AppTextStyles.storyLabel),
      ],
    );
  }

  Widget _buildPostCard(BuildContext context, int index) {
    final provider = context.watch<HomeProvider>();
    final post = provider.posts[index];
    final page = provider.carouselIndex(index);

    return GestureDetector(
      onTap: () => context.go('${NamedRoutes.home.routeName}/${NamedRoutes.reels.routeName}'),
      child: AspectRatio(
        aspectRatio: NumberConstant.postAspectRatio,
        child: ClipRRect(
          borderRadius: .circular(NumberConstant.postBorderRadius),
          child: Stack(
            fit: .expand,
            children: [
              PageView.builder(
                itemCount: post.images.length,
                onPageChanged: (value) => context.read<HomeProvider>().setCarouselIndex(index, value),
                itemBuilder: (_, imageIndex) => Image.asset(post.images[imageIndex], fit: .cover),
              ),
              Positioned(
                top: 20,
                left: 20,
                right: 20,
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Row(
                      spacing: 14,
                      children: [
                        GradientAvatar(image: post.avatar, size: 46),
                        Column(
                          crossAxisAlignment: .start,
                          spacing: 3,
                          children: [
                            Text(post.username, style: AppTextStyles.username),
                            Text(post.timeAgo, style: AppTextStyles.meta),
                          ],
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () => context.read<HomeProvider>().toggleSave(index),
                      child: Padding(
                        padding: .all(8),
                        child: SvgPicture.asset(AssetRes.icSave),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 16,
                bottom: 70,
                child: Column(
                  spacing: NumberConstant.actionColumnSpacing,
                  children: [
                    _buildAction(icon: AssetRes.icShare, label: post.shares),
                    _buildAction(icon: AssetRes.icComment, label: post.comments),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.accentCoral,
                        borderRadius: .circular(25),
                      ),
                      padding: .symmetric(horizontal: 14, vertical: 14),
                      child: Column(
                        spacing: 6,
                        children: [
                          SvgPicture.asset(AssetRes.icLike, colorFilter: .mode(AppColors.white, .srcIn)),
                          Text(post.likes, style: AppTextStyles.actionCount),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 36,
                bottom: 24,
                child: _buildPageIndicator(post, page),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAction({required String icon, required String label}) {
    return Column(
      spacing: 4,
      children: [
        SvgPicture.asset(icon),
        Text(label, style: AppTextStyles.actionCount),
      ],
    );
  }

  Widget _buildPageIndicator(PostModel post, int page) {
    return Row(
      spacing: 6,
      children: List.generate(
        post.images.length,
        (i) => Container(
          width: i == page ? 30 : 7,
          height: 5,
          decoration: BoxDecoration(
            color: i == page ? AppColors.white : AppColors.white50,
            borderRadius: .circular(9),
          ),
        ),
      ),
    );
  }
}
