import 'package:flutter/material.dart';

import '../../../core/theme/app_text_styles.dart';

class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Shop', style: AppTextStyles.title),
    );
  }
}

