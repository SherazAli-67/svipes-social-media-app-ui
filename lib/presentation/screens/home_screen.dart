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
import 'package:svipes_social_app/presentation/widgets/bounce_tap.dart';
import 'package:svipes_social_app/presentation/widgets/double_tap_heart_overlay.dart';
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

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> with SingleTickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final Animation<double> _headerFade;
  late final Animation<Offset> _headerSlide;
  late final Animation<double> _feedFade;
  late final Animation<Offset> _feedSlide;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: NumberConstant.screenEntranceDurationMs),
    );
    _headerFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0, 0.55, curve: Curves.easeOut),
    );
    _headerSlide = Tween<Offset>(begin: const Offset(0, -0.12), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0, 0.55, curve: Curves.easeOutCubic),
      ),
    );
    _feedFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.25, 1, curve: Curves.easeOut),
    );
    _feedSlide = Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.25, 1, curve: Curves.easeOutCubic),
      ),
    );
    _entranceController.forward();
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        children: [
          FadeTransition(
            opacity: _headerFade,
            child: SlideTransition(
              position: _headerSlide,
              child: _buildHeader(context),
            ),
          ),
          Expanded(
            child: FadeTransition(
              opacity: _feedFade,
              child: SlideTransition(
                position: _feedSlide,
                child: ListView.separated(
                  padding: .fromLTRB(
                    NumberConstant.horizontalPadding,
                    NumberConstant.feedSpacing,
                    NumberConstant.horizontalPadding,
                    24,
                  ),
                  itemCount: context.watch<HomeProvider>().posts.length,
                  separatorBuilder: (_, _) => const SizedBox(height: NumberConstant.feedSpacing),
                  itemBuilder: (context, index) => _StaggeredEntrance(
                    index: index,
                    child: _PostCard(index: index),
                  ),
                ),
              ),
            ),
          ),
        ],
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
        padding: .fromLTRB(NumberConstant.horizontalPadding, 12 + 52, NumberConstant.horizontalPadding, 16),
        child: Column(
          spacing: NumberConstant.headerContentSpacing,
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                SvgPicture.asset(AssetRes.icLogo),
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
          BounceTap(
            onTap: () {},
            child: Padding(
              padding: .symmetric(horizontal: 14, vertical: 10),
              child: SvgPicture.asset(AssetRes.icNotification),
            ),
          ),
          BounceTap(
            onTap: () {},
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: .circular(26),
              ),
              padding: .symmetric(horizontal: 18, vertical: 10),
              child: SvgPicture.asset(AssetRes.icMessage),
            ),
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
        itemBuilder: (context, index) => _StoryItem(story: AppData.stories[index]),
      ),
    );
  }
}

class _StaggeredEntrance extends StatefulWidget {
  final int index;
  final Widget child;

  const _StaggeredEntrance({required this.index, required this.child});

  @override
  State<_StaggeredEntrance> createState() => _StaggeredEntranceState();
}

class _StaggeredEntranceState extends State<_StaggeredEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
    final delay = Duration(milliseconds: NumberConstant.feedStaggerDelayMs * widget.index);
    Future<void>.delayed(delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: widget.child,
      ),
    );
  }
}

class _StoryItem extends StatelessWidget {
  final StoryModel story;

  const _StoryItem({required this.story});

  @override
  Widget build(BuildContext context) {
    return BounceTap(
      onTap: () {},
      child: Column(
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
      ),
    );
  }
}

class _PostCard extends StatefulWidget {
  final int index;

  const _PostCard({required this.index});

  @override
  State<_PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<_PostCard> {
  final GlobalKey<DoubleTapHeartOverlayState> _heartKey = GlobalKey();
  bool _likePulse = false;
  bool _savePulse = false;

  Future<void> _runPulse(void Function(bool) setPulse) async {
    setPulse(true);
    await Future<void>.delayed(const Duration(milliseconds: NumberConstant.actionPulseDurationMs));
    if (!mounted) return;
    setPulse(false);
  }

  void _onDoubleTap() {
    context.read<HomeProvider>().likeIfNeeded(widget.index);
    _heartKey.currentState?.play();
    _runPulse((v) => setState(() => _likePulse = v));
  }

  void _onLikeTap() {
    context.read<HomeProvider>().toggleLike(widget.index);
    _runPulse((v) => setState(() => _likePulse = v));
  }

  void _onSaveTap() {
    context.read<HomeProvider>().toggleSave(widget.index);
    _runPulse((v) => setState(() => _savePulse = v));
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeProvider>();
    final post = provider.posts[widget.index];
    final page = provider.carouselIndex(widget.index);
    final liked = provider.isLiked(widget.index);
    final saved = provider.isSaved(widget.index);

    return GestureDetector(
      onTap: () => context.go('${NamedRoutes.home.routeName}/${NamedRoutes.reels.routeName}'),
      onDoubleTap: _onDoubleTap,
      child: AspectRatio(
        aspectRatio: NumberConstant.postAspectRatio,
        child: ClipRRect(
          borderRadius: .circular(NumberConstant.postBorderRadius),
          child: Stack(
            fit: .expand,
            children: [
              PageView.builder(
                itemCount: post.images.length,
                onPageChanged: (value) => context.read<HomeProvider>().setCarouselIndex(widget.index, value),
                itemBuilder: (_, imageIndex) => Image.asset(post.images[imageIndex], fit: .cover),
              ),
              DoubleTapHeartOverlay(key: _heartKey),
              Positioned(
                top: 20,
                left: 20,
                right: 16,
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
                    BounceTap(
                      onTap: _onSaveTap,
                      child: AnimatedScale(
                        scale: _savePulse ? NumberConstant.actionPulseScale : 1,
                        duration: const Duration(milliseconds: NumberConstant.actionPulseDurationMs),
                        curve: Curves.easeOut,
                        child: Padding(
                          padding: .all(8),
                          child: SvgPicture.asset(
                            AssetRes.icSave,
                            colorFilter: saved ? .mode(AppColors.accentCoral, .srcIn) : null,
                          ),
                        ),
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
                    BounceTap(
                      onTap: _onLikeTap,
                      child: AnimatedScale(
                        scale: _likePulse ? NumberConstant.actionPulseScale : 1,
                        duration: const Duration(milliseconds: NumberConstant.actionPulseDurationMs),
                        curve: Curves.easeOut,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.accentCoral,
                            borderRadius: .circular(25),
                          ),
                          padding: .symmetric(horizontal: 14, vertical: 14),
                          child: Column(
                            spacing: 6,
                            children: [
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: NumberConstant.pressScaleDurationMs),
                                switchInCurve: Curves.easeOut,
                                switchOutCurve: Curves.easeIn,
                                transitionBuilder: (child, animation) => ScaleTransition(
                                  scale: animation,
                                  child: FadeTransition(opacity: animation, child: child),
                                ),
                                child: liked
                                    ? Icon(
                                        Icons.favorite_rounded,
                                        key: const ValueKey('liked'),
                                        color: AppColors.white,
                                        size: 22,
                                      )
                                    : SvgPicture.asset(
                                        AssetRes.icLike,
                                        key: const ValueKey('unliked'),
                                      ),
                              ),
                              Text(post.likes, style: AppTextStyles.actionCount),
                            ],
                          ),
                        ),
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
        (i) {
          final active = i == page;
          return AnimatedContainer(
            duration: const Duration(milliseconds: NumberConstant.pageIndicatorDurationMs),
            curve: Curves.easeOut,
            width: active ? 30 : 7,
            height: 5,
            decoration: BoxDecoration(
              color: active ? AppColors.white : AppColors.white50,
              borderRadius: .circular(9),
            ),
          );
        },
      ),
    );
  }
}
