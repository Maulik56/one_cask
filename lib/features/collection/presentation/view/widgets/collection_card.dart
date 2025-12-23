import 'package:flutter/material.dart';
import 'package:one_cask/core/theme/app_colors.dart';
import 'package:one_cask/core/theme/app_text_styles.dart';
import 'package:one_cask/gen/assets.gen.dart';
import 'package:one_cask/gen/fonts.gen.dart';

import '../../../data/models/collection_item.dart';

class CollectionCard extends StatelessWidget {
  const CollectionCard({super.key, required this.item, this.onTap});

  final CollectionItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final imageProvider = (item.image?.isNotEmpty ?? false)
        ? AssetImage(item.image!)
        : Assets.images.bottle.provider();
    final heroTag = 'item-${item.id}';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Ink(
        decoration: BoxDecoration(
          color: AppColors.card,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Center(
                child: Hero(
                  tag: heroTag,
                  child: Image(
                    image: imageProvider,
                    height: 160,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    item.name,
                    style: AppTextStyles.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "(${item.id})",
                    style: AppTextStyles.small.copyWith(
                      color: AppColors.textD7D5D1,
                      fontFamily: FontFamily.lato,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
