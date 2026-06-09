import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_webapp/core/common/widgets/hexashop_footer.dart';
import 'package:product_webapp/core/common/widgets/loader.dart';
import 'package:product_webapp/core/theme/app_colors.dart';
import 'package:product_webapp/features/homescreen/presentation/bloc/products_bloc.dart';
import 'package:product_webapp/features/homescreen/presentation/widgets/homescreen_explore_section.dart';
import 'package:product_webapp/features/homescreen/presentation/widgets/homescreen_image_container.dart';
import 'package:product_webapp/features/homescreen/presentation/widgets/homescreen_products.dart';

class HomescreenWeb extends StatelessWidget {
  const HomescreenWeb({super.key});

  static const _maxContentWidth = 1240.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        final isTablet = screenWidth < 1024;

        final horizontalPadding = isTablet ? 24.0 : 48.0;
        final heroHeight = isTablet ? 480.0 : 560.0;
        final columnGap = isTablet ? 16.0 : 24.0;
        final leftFlex = isTablet ? 40 : 52;
        final rightFlex = isTablet ? 60 : 48;

        return ColoredBox(
          color: AppColors.pageBackground,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ColoredBox(
                  color: AppColors.white,
                  child: Padding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  isTablet ? 28 : 40,
                  horizontalPadding,
                  isTablet ? 36 : 48,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints:
                        const BoxConstraints(maxWidth: _maxContentWidth),
                    child: SizedBox(
                      height: heroHeight,
                      width: double.infinity,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            flex: leftFlex,
                            child: HomescreenImageContainer(
                              title: 'We Are Hexashop',
                              subTitle:
                                  'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
                              titleSize: isTablet ? 34 : 52,
                              subtitleSize: isTablet ? 14 : 16,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: isTablet ? 16 : 48,
                              ),
                              buttonLabel: 'Purchase Now',
                            ),
                          ),
                          SizedBox(width: columnGap),
                          Expanded(
                            flex: rightFlex,
                            child: HomescreenHeroGrid(
                              height: heroHeight,
                              gap: isTablet ? 12 : 18,
                              tileTitleSize: isTablet ? 20 : 26,
                              tileSubtitleSize: isTablet ? 12 : 14,
                              compact: isTablet,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                  ),
                ),
              _ProductSections(
                horizontalPadding: horizontalPadding,
                isTablet: isTablet,
              ),

              HomescreenExploreSection(
                isTablet: isTablet,
                maxContentWidth: _maxContentWidth,
              ),

              Text('Version: v1.0.0',style: TextStyle(color: Colors.grey,fontSize: 12),),
              const HexashopFooter(),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ProductSections extends StatelessWidget {
  const _ProductSections({
    required this.horizontalPadding,
    required this.isTablet,
  });

  final double horizontalPadding;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        0,
        horizontalPadding,
        isTablet ? 32 : 40,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: HomescreenWeb._maxContentWidth,
          ),
          child: BlocBuilder<ProductsBloc, ProductsState>(
            builder: (context, state) {
              if (state is ProductLoading || state is ProductsInitial) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 48),
                  child: Center(child: Loader()),
                );
              }

              if (state is ProductFailure) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 48),
                  child: Column(
                    children: [
                      Text(
                        state.message,
                        style: const TextStyle(color: AppColors.textPrimary),
                      ),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: () => context
                            .read<ProductsBloc>()
                            .add(FetchProductCategories()),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }

              if (state is ProductSuccess) {
                final categories = state.allProducts
                    .where((category) => category.products.isNotEmpty)
                    .toList();

                if (categories.isEmpty) {
                  final message = state.allProducts.isEmpty
                      ? 'No categories found. Add rows to product_categories.'
                      : 'Categories exist but no products are linked. '
                          'Check product_category_id on each product row.';

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 48),
                    child: Text(message),
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var i = 0; i < categories.length; i++) ...[
                      if (i > 0) SizedBox(height: isTablet ? 36 : 48),
                      HomescreenProductSection(
                        title: categories[i].productCategory,
                        products: categories[i].products,
                        isTablet: isTablet,
                      ),
                    ],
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
