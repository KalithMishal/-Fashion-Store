import 'package:flutter/material.dart';

/// Editorial imagery with high-quality filtering, graceful loading, and error fallbacks.
/// Avoids [BackdropFilter] in placeholders so Windows/desktop stays sharp.
class AtelierImage extends StatelessWidget {
  const AtelierImage({
    super.key,
    this.imageUrl,
    this.imageAsset,
    this.fit = BoxFit.cover,
    this.grayscale = false,
    this.opacity = 1,
  });

  final String? imageUrl;
  final String? imageAsset;
  final BoxFit fit;
  final bool grayscale;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    Widget child;

    if (imageAsset != null) {
      child = Image.asset(
        imageAsset!,
        fit: fit,
        opacity: AlwaysStoppedAnimation(opacity),
        errorBuilder: (context, error, stackTrace) => _fallback(context),
      );
    } else if (imageUrl != null) {
      child = Image.network(
        imageUrl!,
        fit: fit,
        filterQuality: FilterQuality.high,
        isAntiAlias: true,
        opacity: AlwaysStoppedAnimation(opacity),
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return _loading(context);
        },
        errorBuilder: (context, error, stackTrace) => _fallback(context),
      );
    } else {
      child = _fallback(context);
    }

    if (!grayscale) return child;

    return ColorFiltered(
      colorFilter: const ColorFilter.matrix(<double>[
        0.2126, 0.7152, 0.0722, 0, 0,
        0.2126, 0.7152, 0.0722, 0, 0,
        0.2126, 0.7152, 0.0722, 0, 0,
        0, 0, 0, 1, 0,
      ]),
      child: child,
    );
  }

  static Widget _loading(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Stack(
      fit: StackFit.expand,
      children: [
        _placeholderGradient(context),
        Center(
          child: SizedBox(
            width: 28,
            height: 28,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: scheme.primary.withValues(alpha: 0.85),
            ),
          ),
        ),
      ],
    );
  }

  static Widget _fallback(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Stack(
      fit: StackFit.expand,
      children: [
        _placeholderGradient(context),
        // Solid edge (no blur) for Windows sharpness.
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.22)),
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomLeft,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.auto_awesome, size: 16, color: scheme.primary.withValues(alpha: 0.9)),
                const SizedBox(width: 8),
                Text(
                  'ATELIER',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        letterSpacing: 3.2,
                        fontWeight: FontWeight.w900,
                        color: scheme.primary.withValues(alpha: 0.9),
                      ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  static Widget _placeholderGradient(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF0E0E0E),
            scheme.surfaceContainerHighest.withValues(alpha: 0.55),
            const Color(0xFF131313),
          ],
        ),
      ),
    );
  }
}
