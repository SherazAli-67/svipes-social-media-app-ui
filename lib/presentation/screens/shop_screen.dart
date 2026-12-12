import 'package:material_ui/material_ui.dart';
import 'package:svipes_social_app/constants/string_const.dart';
import 'package:svipes_social_app/core/app_textstyles.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(child: Text(StringConst.shop, style: AppTextStyles.screenTitle)),
      ),
    );
  }
}
