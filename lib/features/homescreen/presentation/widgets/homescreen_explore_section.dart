import 'package:flutter/material.dart';
import 'package:product_webapp/core/theme/app_colors.dart';

class HomescreenExploreSection extends StatelessWidget {
  const HomescreenExploreSection({
    super.key,
    required this.isTablet,
    this.maxContentWidth = 1240,
  });

  final bool isTablet;
  final double maxContentWidth;

  static const _bodyText =
      "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged.";

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = isTablet ? 24.0 : 48.0;
    final verticalPadding = isTablet ? 40.0 : 64.0;
    final contentGap = isTablet ? 32.0 : 48.0;

    return Card(
      elevation: 2,
      margin: EdgeInsets.zero,
      color: AppColors.white,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.black26,
      shape: const RoundedRectangleBorder(),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: verticalPadding,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxContentWidth),
            child: isTablet
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _ExploreText(isTablet: true),
                      SizedBox(height: contentGap),
                      const _ExploreImageGrid(isTablet: true),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Expanded(
                        flex: 42,
                        child: _ExploreText(isTablet: false),
                      ),
                      SizedBox(width: contentGap),
                      const Expanded(
                        flex: 58,
                        child: _ExploreImageGrid(isTablet: false),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _ExploreText extends StatelessWidget {
  const _ExploreText({required this.isTablet});

  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Explore Our Products',
          style: TextStyle(
            fontSize: isTablet ? 28 : 36,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
            height: 1.2,
          ),
        ),
        SizedBox(height: isTablet ? 20 : 28),
        for (var i = 0; i < 3; i++) ...[
          Text(
            HomescreenExploreSection._bodyText,
            style: TextStyle(
              fontSize: isTablet ? 14 : 15,
              fontWeight: FontWeight.w400,
              color: AppColors.textSecondary,
              height: 1.7,
            ),
          ),
          if (i < 2) SizedBox(height: isTablet ? 16 : 20),
        ],
      ],
    );
  }
}

class _ExploreImageGrid extends StatelessWidget {
  const _ExploreImageGrid({required this.isTablet});

  final bool isTablet;

  static const _tiles = [
    _ExploreTileData(
      imageAsset: 'assets/explore1.jpg',
      title: 'Leather Bags',
      subTitle: 'Lorem Ipsum is simply dummy text',
    ),
    _ExploreTileData(
      imageAsset: 'assets/explore2.jpg',
    ),
    _ExploreTileData(
      imageAsset: 'assets/explore3.jpg',
    ),
    _ExploreTileData(
      imageAsset: 'assets/explore4.jpg',
      title: 'Different Types',
      subTitle: 'Lorem Ipsum is simply dummy text',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final gap = isTablet ? 12.0 : 18.0;
    final gridHeight = isTablet ? 380.0 : 480.0;

    return SizedBox(
      height: gridHeight,
      width: double.infinity,
      child: Column(
        children: [
          Expanded(child: _buildRow(_tiles.sublist(0, 2), gap)),
          SizedBox(height: gap),
          Expanded(child: _buildRow(_tiles.sublist(2, 4), gap)),
        ],
      ),
    );
  }

  Widget _buildRow(List<_ExploreTileData> tiles, double gap) {
    return Row(
      children: [
        Expanded(child: _ExploreGridTile(tile: tiles[0])),
        SizedBox(width: gap),
        Expanded(child: _ExploreGridTile(tile: tiles[1])),
      ],
    );
  }
}

class _ExploreGridTile extends StatelessWidget {
  const _ExploreGridTile({required this.tile});

  final _ExploreTileData tile;

  @override
  Widget build(BuildContext context) {
    final hasTextOverlay = tile.title != null;

    return ClipRect(
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (hasTextOverlay) const ColoredBox(color: AppColors.white),
          Opacity(
            opacity: hasTextOverlay ? 0.55 : 1,
            child: Image.asset(
              tile.imageAsset,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
          if (hasTextOverlay)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      tile.title!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      tile.subTitle!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textPrimary,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ExploreTileData {
  const _ExploreTileData({
    required this.imageAsset,
    this.title,
    this.subTitle,
  });

  final String imageAsset;
  final String? title;
  final String? subTitle;
}
