import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../collection/data/models/collection_item.dart';
import 'details_history.dart';
import 'details_table.dart';
import 'details_tasting_notes.dart';

class DetailsTabView extends StatelessWidget {
  const DetailsTabView({super.key, required this.item});

  final CollectionItem item;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 35,
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(8),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 12),
          padding: const EdgeInsets.all(3),
          child: TabBar(
            dividerColor: Colors.transparent,
            indicator: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            indicatorSize: TabBarIndicatorSize.tab,
            labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            labelColor: Colors.black,
            unselectedLabelColor: AppColors.textSecondary,
            tabs: const [
              Tab(text: 'Details'),
              Tab(text: 'Tasting notes'),
              Tab(text: 'History'),
            ],
          ),
        ),
        const SizedBox(height: 8),
        ConstrainedBox(
          constraints: BoxConstraints(maxHeight: 610),
          child: TabBarView(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: DetailsTable(item: item),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: DetailsTastingNotes(item: item),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: DetailsHistory(item: item),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
