import 'package:flutter/material.dart';
import 'package:product_webapp/core/theme/app_colors.dart';

class HomescreenImageContainer extends StatelessWidget {
  const HomescreenImageContainer({
    super.key,
    this.width,
    this.height,
    required this.title,
    required this.subTitle,
    required this.titleSize,
    this.subtitleSize = 16,
    this.contentPadding = const EdgeInsets.symmetric(horizontal: 24),
    this.buttonLabel,
    this.imageAsset,
    this.overlayOpacity = 0.4,
    this.compact = false,
  });

  final double? width;
  final double? height;
  final String title;
  final String subTitle;
  final double titleSize;
  final double subtitleSize;
  final EdgeInsetsGeometry contentPadding;
  final String? buttonLabel;
  final String? imageAsset;
  final double overlayOpacity;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 200;

        return Container(
          width: width ?? double.infinity,
          height: height ?? double.infinity,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            color: AppColors.black,
            image: imageAsset != null
                ? DecorationImage(
                    image: AssetImage(imageAsset!),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              ColoredBox(color: Colors.black.withValues(alpha: overlayOpacity)),
              Padding(
                padding: contentPadding,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        title,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: titleSize,
                          fontWeight: FontWeight.w700,
                          height: 1.2,
                        ),
                      ),
                    ),
                    SizedBox(height: compact || isNarrow ? 8 : 12),
                    Text(
                      subTitle,
                      textAlign: TextAlign.center,
                      maxLines: compact || isNarrow ? 2 : 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: subtitleSize,
                        fontWeight: FontWeight.w400,
                        height: 1.4,
                      ),
                    ),
                    if (buttonLabel != null) ...[
                      SizedBox(height: compact || isNarrow ? 12 : 22),
                      _HeroButton(
                        label: buttonLabel!,
                        compact: compact || isNarrow,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HeroButton extends StatelessWidget {
  const _HeroButton({
    required this.label,
    this.compact = false,
  });

  final String label;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.white,
        side: const BorderSide(color: AppColors.white, width: 1.5),
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 14 : 28,
          vertical: compact ? 10 : 14,
        ),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          label,
          style: TextStyle(
            fontSize: compact ? 12 : 14,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}

class HomescreenHeroGrid extends StatelessWidget {
  const HomescreenHeroGrid({
    super.key,
    required this.height,
    this.gap = 18,
    this.tileTitleSize = 26,
    this.tileSubtitleSize = 14,
    this.compact = false,
  });

  final double height;
  final double gap;
  final double tileTitleSize;
  final double tileSubtitleSize;
  final bool compact;

  static const _tiles = [
    _HeroTileData(
      title: 'Women',
      subTitle: 'Best Clothes For Women',
      imageAsset: 'assets/women1.jpg',
    ),
    _HeroTileData(
      title: 'Men',
      subTitle: 'Best Clothes For Men',
      imageAsset: 'assets/men1.jpg',
    ),
    _HeroTileData(
      title: 'Kids',
      subTitle: 'Best Clothes For Kids',
      imageAsset: 'assets/kid1.jpg',
    ),
    _HeroTileData(
      title: 'Accessories',
      subTitle: 'Best Trend Accessories',
      imageAsset: 'assets/explore2.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Column(
        children: [
          Expanded(child: _buildRow(_tiles.sublist(0, 2))),
          SizedBox(height: gap),
          Expanded(child: _buildRow(_tiles.sublist(2, 4))),
        ],
      ),
    );
  }

  Widget _buildRow(List<_HeroTileData> tiles) {
    return Row(
      children: [
        Expanded(child: _buildTile(tiles[0])),
        SizedBox(width: gap),
        Expanded(child: _buildTile(tiles[1])),
      ],
    );
  }

  Widget _buildTile(_HeroTileData tile) {
    return HomescreenImageContainer(
      title: tile.title,
      subTitle: tile.subTitle,
      titleSize: tileTitleSize,
      subtitleSize: tileSubtitleSize,
      contentPadding: EdgeInsets.symmetric(horizontal: compact ? 8 : 16),
      buttonLabel: 'Discover More',
      compact: compact,
      imageAsset: tile.imageAsset,
    );
  }
}

class _HeroTileData {
  const _HeroTileData({
    required this.title,
    required this.subTitle,
    required this.imageAsset,
  });

  final String title;
  final String subTitle;
  final String imageAsset;
}
