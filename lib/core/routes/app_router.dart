import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/view/login_page.dart';
import '../../features/collection/data/models/collection_item.dart';
import '../../features/collection/presentation/view/collection_page.dart';
import '../../features/details/presentation/view/details_page.dart';
import '../../features/onboarding/view/welcome_page.dart';
import '../../features/scan/view/scan_page.dart';
import '../../features/settings/view/settings_page.dart';
import '../../features/shop/view/shop_page.dart';
import '../../features/splash/view/splash_page.dart';
import 'app_shell.dart';

class AppRoutes {
  const AppRoutes._();

  static const splash = '/';
  static const welcome = '/welcome';
  static const login = '/login';
  static const scan = '/scan';
  static const collection = '/collection';
  static const shop = '/shop';
  static const settings = '/settings';
  static const collectionDetails = '/collection/details';
}

final rootNavigatorKey = GlobalKey<NavigatorState>();
final shellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell');

GoRouter buildRouter() {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    navigatorKey: rootNavigatorKey,
    routes: [
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: AppRoutes.splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: AppRoutes.welcome,
        builder: (context, state) => const WelcomePage(),
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: AppRoutes.login,
        builder: (context, state) => const LoginPage(),
      ),
      ShellRoute(
        parentNavigatorKey: rootNavigatorKey,
        navigatorKey: shellNavigatorKey,
        builder: (context, state, child) => AppShell(state: state, child: child),
        routes: [
          GoRoute(
            parentNavigatorKey: shellNavigatorKey,
            path: AppRoutes.scan,
            builder: (context, state) => const ScanPage(),
          ),
          GoRoute(
            parentNavigatorKey: shellNavigatorKey,
            path: AppRoutes.collection,
            builder: (context, state) => const CollectionPage(),
          ),
          GoRoute(
            parentNavigatorKey: shellNavigatorKey,
            path: AppRoutes.shop,
            builder: (context, state) => const ShopPage(),
          ),
          GoRoute(
            parentNavigatorKey: shellNavigatorKey,
            path: AppRoutes.settings,
            builder: (context, state) => const SettingsPage(),
          ),
        ],
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: AppRoutes.collectionDetails,
        builder: (context, state) {
          final item = state.extra as CollectionItem?;
          return DetailsPage(item: item, itemId: null);
        },
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('Route error: ${state.error}')),
    ),
  );
}

