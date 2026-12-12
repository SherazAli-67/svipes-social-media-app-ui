import 'package:material_ui/material_ui.dart';
import 'package:svipes_social_app/constants/number_constant.dart';
import 'package:svipes_social_app/core/app_colors.dart';

class GradientAvatar extends StatelessWidget {
  final String image;
  final double size;
  final Color borderColor;
  final double borderWidth;

  const GradientAvatar({
    super.key,
    required this.image,
    required this.size,
    this.borderColor = AppColors.borderOrange,
    this.borderWidth = NumberConstant.avatarBorderWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: .circle,
        border: .all(color: borderColor, width: borderWidth),
      ),
      padding: .all(borderWidth),
      child: ClipOval(
        child: Image.asset(image, width: size, height: size, fit: .cover),
      ),
    );
  }
}
