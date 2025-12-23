import 'package:flutter/material.dart';

import '../../../core/theme/app_text_styles.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Settings', style: AppTextStyles.title),
    );
  }
}

