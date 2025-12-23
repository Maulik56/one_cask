import 'package:flutter/material.dart';
import 'package:one_cask/gen/assets.gen.dart';

class CommonBackground extends StatelessWidget {
  const CommonBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.images.bg.path),
            fit: BoxFit.fill,
          ),
        ),
        child: child,
      ),
    );
  }
}
