import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:one_cask/common/widgets/common_background.dart';
import 'package:one_cask/core/routes/app_router.dart';
import 'package:one_cask/gen/assets.gen.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _goNext();
  }

  Future<void> _goNext() async {
    await Future<void>.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    context.go(AppRoutes.welcome);
  }

  @override
  Widget build(BuildContext context) {
    return CommonBackground(
      child: Center(
        child: Assets.images.logo.image(height: 140, width: 140),
      ),
    );
  }
}
