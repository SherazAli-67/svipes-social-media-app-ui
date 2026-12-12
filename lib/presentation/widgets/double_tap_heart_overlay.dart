import 'package:material_ui/material_ui.dart';
import 'package:svipes_social_app/core/app_colors.dart';

class DoubleTapHeartOverlay extends StatefulWidget {
  const DoubleTapHeartOverlay({super.key});

  @override
  State<DoubleTapHeartOverlay> createState() => DoubleTapHeartOverlayState();
}

class DoubleTapHeartOverlayState extends State<DoubleTapHeartOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  late final Animation<double> _opacity;
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 500))
      ..addStatusListener((status) {
        if (status == .completed && mounted) {
          setState(() => _visible = false);
        }
      });
    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.6, end: 1.15), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 1.15, end: 1.0), weight: 60),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _opacity = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.0), weight: 25),
      TweenSequenceItem(tween: ConstantTween(1.0), weight: 35),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 40),
    ]).animate(_controller);
  }

  void play() {
    setState(() => _visible = true);
    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_visible) return const SizedBox.shrink();
    return IgnorePointer(
      child: Center(
        child: FadeTransition(
          opacity: _opacity,
          child: ScaleTransition(
            scale: _scale,
            child: Icon(
              Icons.favorite_rounded,
              color: AppColors.white,
              size: 96,
              shadows: [
                Shadow(
                  color: AppColors.accentCoral.withValues(alpha: 0.55),
                  blurRadius: 24,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
