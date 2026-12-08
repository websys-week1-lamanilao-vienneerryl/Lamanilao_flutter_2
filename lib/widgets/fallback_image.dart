import 'package:material_ui/material_ui.dart';

class FallbackImage extends StatelessWidget {
  const FallbackImage({
    super.key,
    this.assetPath,
    this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.placeholderIcon = Icons.image_outlined,
    this.backgroundColor = const Color(0xFFE8E8EF),
    this.iconColor = const Color(0xFF25244A),
  });

  final String? assetPath;
  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final IconData placeholderIcon;
  final Color backgroundColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final asset = assetPath?.trim() ?? '';
    final url = imageUrl?.trim() ?? '';
    return LayoutBuilder(
      builder: (context, constraints) {
        final pixelRatio = MediaQuery.devicePixelRatioOf(context);
        final cacheWidth = _cacheDimension(
          width,
          constraints.maxWidth,
          pixelRatio,
        );
        final cacheHeight = _cacheDimension(
          height,
          constraints.maxHeight,
          pixelRatio,
        );
        final Widget? image = asset.isNotEmpty
            ? Image.asset(
                asset,
                width: width,
                height: height,
                fit: fit,
                cacheWidth: cacheWidth,
                cacheHeight: cacheHeight,
                errorBuilder: (context, error, stackTrace) =>
                    _buildFallback(context),
              )
            : url.isNotEmpty
            ? Image.network(
                url,
                width: width,
                height: height,
                fit: fit,
                cacheWidth: cacheWidth,
                cacheHeight: cacheHeight,
                errorBuilder: (context, error, stackTrace) =>
                    _buildFallback(context),
              )
            : null;

        return image ?? _buildFallback(context);
      },
    );
  }

  int? _cacheDimension(double? requested, double available, double pixelRatio) {
    final logicalSize = requested ?? available;
    if (!logicalSize.isFinite || logicalSize <= 0) return null;
    return (logicalSize * pixelRatio).round();
  }

  Widget _buildFallback(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: backgroundColor,
      alignment: Alignment.center,
      child: Icon(placeholderIcon, color: iconColor),
    );
  }
}
