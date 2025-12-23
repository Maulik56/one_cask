import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:one_cask/gen/assets.gen.dart';
import 'package:one_cask/gen/fonts.gen.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'app_router.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.state, required this.child});

  final GoRouterState state;
  final Widget child;

  int get _currentIndex {
    final location = state.matchedLocation;
    if (location.startsWith(AppRoutes.collection)) return 1;
    if (location.startsWith(AppRoutes.shop)) return 2;
    if (location.startsWith(AppRoutes.settings)) return 3;
    return 0;
  }

  void _go(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go(AppRoutes.scan);
        break;
      case 1:
        context.go(AppRoutes.collection);
        break;
      case 2:
        context.go(AppRoutes.shop);
        break;
      case 3:
        context.go(AppRoutes.settings);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(Assets.images.bg.path),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: child,
        bottomNavigationBar: Container(
          color: AppColors.bottomBarColor,
          child: SafeArea(
            top: false,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _NavItem(
                  label: 'Scan',
                  assetPath: Assets.images.scan,
                  active: _currentIndex == 0,
                  onTap: () => _go(context, 0),
                ),
                _NavItem(
                  label: 'Collection',
                  assetPath: Assets.images.collection,
                  active: _currentIndex == 1,
                  onTap: () => _go(context, 1),
                ),
                _NavItem(
                  label: 'Shop',
                  assetPath: Assets.images.shop,
                  active: _currentIndex == 2,
                  onTap: () => _go(context, 2),
                ),
                _NavItem(
                  label: 'Settings',
                  assetPath: Assets.images.setting,
                  active: _currentIndex == 3,
                  onTap: () => _go(context, 3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.assetPath,
    required this.active,
    required this.onTap,
  });

  final String label;
  final String assetPath;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.textPrimary : AppColors.textSecondary.withOpacity(0.7);
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                assetPath,
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: AppTextStyles.small.copyWith(
                  color: color,
                  fontFamily: FontFamily.lato,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
