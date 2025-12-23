import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:one_cask/gen/assets.gen.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../data/models/collection_item.dart';
import '../bloc/collection_bloc.dart';
import 'widgets/collection_card.dart';

class CollectionPage extends StatefulWidget {
  const CollectionPage({super.key});

  @override
  State<CollectionPage> createState() => _CollectionPageState();
}

class _CollectionPageState extends State<CollectionPage> {
  @override
  void initState() {
    super.initState();
    context.read<CollectionBloc>().add(const CollectionStarted());
  }

  void _openDetails(CollectionItem item) {
    context.push(AppRoutes.collectionDetails, extra: item);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.myCollection,
          style: AppTextStyles.heading.copyWith(fontSize: 32),
        ),
        actions: [
          IconButton(
            icon: Stack(
              children: [
                SvgPicture.asset(
                  Assets.images.bell,
                  height: 24,
                  width: 24,
                ),
                Positioned(
                  right: 0,
                  bottom: 4,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(color: AppColors.error, shape: BoxShape.circle),
                  ),
                )
              ],
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: BlocBuilder<CollectionBloc, CollectionState>(
            builder: (context, state) {
              if (state is CollectionLoading || state is CollectionInitial) {
                return const Center(child: CircularProgressIndicator(color: AppColors.primary));
              }

              if (state is CollectionError) {
                return _ErrorState(
                    message: state.message,
                    onRetry: () => context.read<CollectionBloc>().add(const CollectionStarted()));
              }

              if (state is CollectionLoaded) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (state.offline)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: _Banner(text: AppStrings.offlineBanner, color: Colors.orange),
                      ),
                    if (state.fromCache && state.refreshing)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: _Banner(text: AppStrings.refreshing, color: AppColors.primary),
                      ),
                    Expanded(
                      child: RefreshIndicator(
                        color: AppColors.primary,
                        onRefresh: () async {
                          context.read<CollectionBloc>().add(const CollectionRefreshed());
                        },
                        child: GridView.builder(
                          padding: const EdgeInsets.only(top: 8, bottom: 12),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 8,
                            crossAxisSpacing: 8,
                            childAspectRatio: 0.56,
                          ),
                          itemCount: state.items.length,
                          itemBuilder: (context, index) {
                            final item = state.items[index];
                            return CollectionCard(item: item, onTap: () => _openDetails(item));
                          },
                        ),
                      ),
                    ),
                  ],
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({required this.text, required this.color});
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color),
      ),
      child: Text(text, style: AppTextStyles.small.copyWith(color: color)),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, style: AppTextStyles.body, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: onRetry,
            child: const Text(AppStrings.tryAgain),
          ),
        ],
      ),
    );
  }
}
