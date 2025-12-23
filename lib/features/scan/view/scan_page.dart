import 'package:flutter/material.dart';

import '../../../core/theme/app_text_styles.dart';

class ScanPage extends StatelessWidget {
  const ScanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Scan', style: AppTextStyles.title),
    );
  }
}

