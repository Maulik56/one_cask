import 'package:flutter/material.dart';
import 'package:one_cask/gen/fonts.gen.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../collection/data/models/collection_item.dart';

class DetailsTable extends StatelessWidget {
  const DetailsTable({super.key, required this.item});
  final CollectionItem item;

  @override
  Widget build(BuildContext context) {
    final rows = <MapEntry<String, String>>[
      MapEntry('Distillery', item.distillery),
      MapEntry('Region', item.region),
      MapEntry('Country', item.country ?? '-'),
      MapEntry('Type', item.type ?? item.cask),
      MapEntry('Age statement', '${item.age} years'),
      MapEntry('Filled', item.filled ?? '-'),
      MapEntry('Bottled', item.bottled ?? '-'),
      MapEntry('Cask number', item.id),
      MapEntry('ABV', '${item.abv.toStringAsFixed(1)}%'),
      MapEntry('Size', item.size ?? '-'),
      MapEntry('Finish', item.finish ?? item.cask),
      MapEntry('Price', '\$${item.price.toStringAsFixed(0)}'),
      MapEntry('Description', item.description),
    ];

    return Column(
      children: rows
          .map(
            (row) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    row.key,
                    style: AppTextStyles.subtitle.copyWith(
                      color: Colors.white,
                      fontFamily: FontFamily.lato,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      row.value,
                      textAlign: TextAlign.right,
                      style: AppTextStyles.subtitle.copyWith(
                        color: AppColors.textB8BDBF,
                        fontFamily: FontFamily.lato,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
