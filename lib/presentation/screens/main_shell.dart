import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:svipes_social_app/constants/string_const.dart';
import 'package:svipes_social_app/presentation/widgets/bottom_nav_bar.dart';

class MainShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavBar(
        currentIndex: navigationShell.currentIndex,
        onTap: (index) => navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex),
        onAddTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(StringConst.comingSoon))),
      ),
    );
  }
}
