import 'package:go_router/go_router.dart';
import 'package:svipes_social_app/presentation/screens/discover_screen.dart';
import 'package:svipes_social_app/presentation/screens/home_screen.dart';
import 'package:svipes_social_app/presentation/screens/main_shell.dart';
import 'package:svipes_social_app/presentation/screens/me_screen.dart';
import 'package:svipes_social_app/presentation/screens/reels_screen.dart';
import 'package:svipes_social_app/presentation/screens/shop_screen.dart';

GoRouter router = GoRouter(
  initialLocation: NamedRoutes.home.routeName,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => MainShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: NamedRoutes.home.routeName,
              builder: (context, state) => const HomeScreen(),
              routes: [
                GoRoute(
                  path: NamedRoutes.reels.routeName,
                  builder: (context, state) => const ReelsScreen(),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: NamedRoutes.shop.routeName,
              builder: (context, state) => const ShopScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: NamedRoutes.discover.routeName,
              builder: (context, state) => const DiscoverScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: NamedRoutes.me.routeName,
              builder: (context, state) => const MeScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);

enum NamedRoutes {
  home('/home'),
  reels('reels'),
  shop('/shop'),
  discover('/discover'),
  me('/me');

  final String routeName;
  const NamedRoutes(this.routeName);
}
