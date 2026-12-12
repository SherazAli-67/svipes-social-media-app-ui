import 'package:material_ui/material_ui.dart';
import 'package:svipes_social_app/constants/string_const.dart';
import 'package:svipes_social_app/core/app_colors.dart';
import 'package:svipes_social_app/routing/router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: StringConst.appTitle,
      theme: ThemeData(
        brightness: .dark,
        fontFamily: StringConst.appFontFamily,
        scaffoldBackgroundColor: AppColors.black,
        colorScheme: .dark(surface: AppColors.black),
      ),
      routerConfig: router,
      builder: (ctx, child) => child!,
    );
  }
}
