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
import 'package:svipes_social_app/presentation/widgets/double_tap_heart_overlay.dart';
import 'package:video_player/video_player.dart';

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
        itemBuilder: (context, index) => _ReelPage(
          reel: provider.reels[index],
          index: index,
          isActive: provider.currentIndex == index,
        ),
      ),
    );
  }
}

class _ReelPage extends StatefulWidget {
  final ReelModel reel;
  final int index;
  final bool isActive;

  const _ReelPage({
    required this.reel,
    required this.index,
    required this.isActive,
  });

  @override
  State<_ReelPage> createState() => _ReelPageState();
}

class _ReelPageState extends State<_ReelPage> with SingleTickerProviderStateMixin {
  late final VideoPlayerController _controller;
  late final AnimationController _iconController;
  late final Animation<double> _iconScale;
  late final Animation<double> _iconOpacity;
  final GlobalKey<DoubleTapHeartOverlayState> _heartKey = GlobalKey();
  bool _initialized = false;
  bool _hasError = false;
  bool _isPlaying = false;
  bool _showPlayPauseIcon = false;
  IconData _playPauseIcon = Icons.play_arrow_rounded;

  @override
  void initState() {
    super.initState();
    _iconController = AnimationController(vsync: this, duration: const Duration(milliseconds: 500))
      ..addStatusListener((status) {
        if (status == .completed && mounted) setState(() => _showPlayPauseIcon = false);
      });
    _iconScale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.6, end: 1.15), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 1.15, end: 1.0), weight: 60),
    ]).animate(CurvedAnimation(parent: _iconController, curve: Curves.easeOut));
    _iconOpacity = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.0), weight: 25),
      TweenSequenceItem(tween: ConstantTween(1.0), weight: 35),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 40),
    ]).animate(_iconController);
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.reel.media))
      ..setLooping(true)
      ..initialize().then((_) {
        if (!mounted) return;
        setState(() {
          _initialized = true;
          _isPlaying = widget.isActive;
        });
        if (widget.isActive) _controller.play();
      }).catchError((_) {
        if (!mounted) return;
        setState(() => _hasError = true);
      });
  }

  @override
  void didUpdateWidget(covariant _ReelPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_initialized) return;
    if (widget.isActive && !oldWidget.isActive) {
      _controller.play();
      setState(() {
        _isPlaying = true;
        _showPlayPauseIcon = false;
      });
    } else if (!widget.isActive && oldWidget.isActive) {
      _controller.pause();
      _controller.seekTo(Duration.zero);
      setState(() {
        _isPlaying = false;
        _showPlayPauseIcon = false;
      });
    }
  }

  @override
  void dispose() {
    _iconController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    if (!_initialized || _hasError) return;
    if (_controller.value.isPlaying) {
      _controller.pause();
      _playPauseIcon = Icons.pause_rounded;
      _isPlaying = false;
    } else {
      _controller.play();
      _playPauseIcon = Icons.play_arrow_rounded;
      _isPlaying = true;
    }
    setState(() => _showPlayPauseIcon = true);
    _iconController.forward(from: 0);
  }

  void _onDoubleTapLike() {
    context.read<ReelsProvider>().likeIfNeeded(widget.index);
    _heartKey.currentState?.play();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: .expand,
      children: [
        _buildVideoLayer(),
        Positioned.fill(
          child: GestureDetector(
            behavior: .opaque,
            onTap: _togglePlayPause,
            onDoubleTap: _onDoubleTapLike,
            child: Center(child: _buildPlayPauseOverlay()),
          ),
        ),
        DoubleTapHeartOverlay(key: _heartKey),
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
                    Expanded(child: _buildReelInfo(context)),
                    _buildActionColumn(context),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPlayPauseOverlay() {
    if (_showPlayPauseIcon) {
      return FadeTransition(
        opacity: _iconOpacity,
        child: ScaleTransition(
          scale: _iconScale,
          child: Container(
            decoration: BoxDecoration(color: AppColors.black.withValues(alpha: 0.45), shape: .circle),
            padding: .all(18),
            child: Icon(_playPauseIcon, color: AppColors.white, size: 48),
          ),
        ),
      );
    }
    if (!_isPlaying && _initialized) {
      return Container(
        decoration: BoxDecoration(color: AppColors.black.withValues(alpha: 0.35), shape: .circle),
        padding: .all(18),
        child: Icon(Icons.play_arrow_rounded, color: AppColors.white, size: 48),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildVideoLayer() {
    if (_hasError) {
      return ColoredBox(
        color: AppColors.black,
        child: Center(child: Icon(Icons.error_outline, color: AppColors.white80, size: 40)),
      );
    }
    if (!_initialized) {
      return ColoredBox(
        color: AppColors.black,
        child: Center(child: CircularProgressIndicator(color: AppColors.white)),
      );
    }
    return SizedBox.expand(
      child: FittedBox(
        fit: .cover,
        child: SizedBox(
          width: _controller.value.size.width,
          height: _controller.value.size.height,
          child: VideoPlayer(_controller),
        ),
      ),
    );
  }

  Widget _buildReelInfo(BuildContext context) {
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
              Text(widget.reel.orderLabel, style: AppTextStyles.orderChip),
            ],
          ),
        ),
        Row(
          spacing: 8,
          children: [
            Text(widget.reel.username, style: AppTextStyles.reelUsername),
            Container(
              width: 4,
              height: 4,
              decoration: BoxDecoration(color: AppColors.white, shape: .circle),
            ),
            GestureDetector(
              onTap: () => context.read<ReelsProvider>().toggleFollow(widget.index),
              child: Text(StringConst.follow, style: AppTextStyles.follow),
            ),
          ],
        ),
        Text(widget.reel.caption, style: AppTextStyles.reelCaption),
        Row(
          spacing: 8,
          children: [
            SvgPicture.asset(AssetRes.icMusic),
            Flexible(child: Text(widget.reel.musicTitle, style: AppTextStyles.music, overflow: .ellipsis)),
          ],
        ),
      ],
    );
  }

  Widget _buildActionColumn(BuildContext context) {
    final liked = context.watch<ReelsProvider>().isLiked(widget.index);

    return Column(
      spacing: NumberConstant.actionColumnSpacing,
      children: [
        ClipOval(
          child: Image.asset(widget.reel.avatar, width: 44, height: 44, fit: .cover),
        ),
        GestureDetector(
          onTap: () => context.read<ReelsProvider>().toggleLike(widget.index),
          child: Column(
            spacing: 4,
            children: [
              Padding(
                padding: .all(4),
                child: liked
                    ? Icon(Icons.favorite_rounded, color: AppColors.accentCoral, size: 28)
                    : SvgPicture.asset(AssetRes.icReelLike),
              ),
              Text(widget.reel.likes, style: AppTextStyles.actionCount),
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
            Text(widget.reel.comments, style: AppTextStyles.actionCount),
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
