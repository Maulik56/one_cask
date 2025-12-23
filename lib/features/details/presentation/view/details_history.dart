import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../collection/data/models/collection_item.dart';

class DetailsHistory extends StatelessWidget {
  const DetailsHistory({super.key, required this.item});

  final CollectionItem item;

  @override
  Widget build(BuildContext context) {
    return Text(item.description, style: AppTextStyles.body);
  }
}

