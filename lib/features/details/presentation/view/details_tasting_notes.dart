import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../collection/data/models/collection_item.dart';

class DetailsTastingNotes extends StatelessWidget {
  const DetailsTastingNotes({super.key, required this.item});

  final CollectionItem item;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: item.tastingNotes.map((note) => _Chip(label: note)).toList(),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white12),
      ),
      child: Text(label, style: AppTextStyles.small),
    );
  }
}

