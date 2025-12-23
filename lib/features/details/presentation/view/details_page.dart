import 'package:flutter/material.dart';
import 'package:one_cask/gen/assets.gen.dart';
import 'package:one_cask/gen/fonts.gen.dart';

import '../../../../common/widgets/common_background.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../collection/data/models/collection_item.dart';
import 'details_tab_view.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key, this.item, this.itemId});

  final CollectionItem? item;
  final String? itemId;

  String _extractCaskNo(String name) {
    final m = RegExp(r'#\s*(\d+)').firstMatch(name);
    return m != null ? '#${m.group(1)}' : '';
  }

  @override
  Widget build(BuildContext context) {
    if (item == null) {
      return Scaffold(
        body: Center(
          child: Text(AppStrings.missingItem, style: AppTextStyles.body),
        ),
      );
    }

    final imageProvider = (item!.image?.isNotEmpty ?? false)
        ? AssetImage(item!.image!)
        : Assets.images.bottle.provider();
    final heroTag = 'item-${item!.id}';
    final caskNo = _extractCaskNo(item?.name ?? "");

    return CommonBackground(
      child: SafeArea(
        child: DefaultTabController(
          length: 3,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Genesis Collection',
                      style: AppTextStyles.small.copyWith(
                        fontSize: 12,
                        color: AppColors.textPrimary,
                        fontFamily: FontFamily.lato,
                      ),
                    ),
                    IconButton(
                      icon: CircleAvatar(
                        radius: 20,
                        backgroundColor: AppColors.bottomBarColor,
                        child: const Icon(Icons.close, color: AppColors.textPrimary),
                      ),
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  color: AppColors.bottomBarColor,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        Assets.images.genuineIcon.path,
                        height: 24,
                        width: 24,
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Genuine Bottle (Unopened)',
                          style: AppTextStyles.button.copyWith(
                            color: Colors.white,
                            fontSize: 14,
                            fontFamily: FontFamily.lato,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down_outlined,
                        color: AppColors.secondary,
                      )
                    ],
                  ),
                ),
                SizedBox(height: 30),
                Center(
                  child: Hero(
                    tag: heroTag,
                    child: Image(
                      image: imageProvider,
                      height: 400,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Container(
                  color: AppColors.card,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item?.id ?? "",
                              style: AppTextStyles.small
                                  .copyWith(fontSize: 12, fontFamily: FontFamily.lato),
                            ),
                            const SizedBox(height: 6),
                            RichText(
                              text: TextSpan(
                                style: AppTextStyles.heading.copyWith(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w500,
                                ),
                                children: [
                                  TextSpan(text: '${item?.distillery ?? ""} '),
                                  TextSpan(
                                    text: '${item?.age ?? ""} Year old ',
                                    style: const TextStyle(color: Color(0xFFC79A2B)), // gold
                                  ),
                                  TextSpan(
                                    text: caskNo,
                                    style: const TextStyle(fontSize: 34, color: Color(0xFFEFEFEF)),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      DetailsTabView(item: item!),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                Center(
                  child: SizedBox(
                    width: 200,
                    height: 40,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.add, color: Colors.black),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.black,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () {},
                      label: Text('Add to my collection', style: AppTextStyles.button),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
