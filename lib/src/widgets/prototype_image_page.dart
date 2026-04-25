import 'package:flutter/material.dart';

/// Renders a full-screen prototype screenshot inside a 390x844 "phone page"
/// with vertical scrolling, so long Stitch exports can be viewed end-to-end.
///
/// Optionally supports tap zones (normalized [0..1] rects) for navigation.
class PrototypeImagePage extends StatelessWidget {
  const PrototypeImagePage({
    super.key,
    required this.assetPath,
    this.backgroundColor = const Color(0xFF0A0A0A),
    this.maxPhoneWidth = 420,
    this.cornerRadius = 26,
    this.tapZones = const [],
  });

  final String assetPath;
  final Color backgroundColor;
  final double maxPhoneWidth;
  final double cornerRadius;
  final List<PrototypeTapZone> tapZones;

  static const double _phoneAspect = 390 / 844;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: backgroundColor,
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxPhoneWidth),
          child: AspectRatio(
            aspectRatio: _phoneAspect,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(cornerRadius),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ColoredBox(
                      color: backgroundColor,
                      child: SingleChildScrollView(
                        child: Image.asset(
                          assetPath,
                          fit: BoxFit.fitWidth,
                          width: double.infinity,
                          filterQuality: FilterQuality.high,
                        ),
                      ),
                    ),
                  ),
                  if (tapZones.isNotEmpty)
                    Positioned.fill(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final w = constraints.maxWidth;
                          final h = constraints.maxHeight;
                          return Stack(
                            children: [
                              for (final z in tapZones)
                                Positioned(
                                  left: z.rect.left * w,
                                  top: z.rect.top * h,
                                  width: z.rect.width * w,
                                  height: z.rect.height * h,
                                  child: GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    onTap: z.onTap,
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class PrototypeTapZone {
  const PrototypeTapZone({
    required this.rect,
    required this.onTap,
  });

  /// Normalized rect where 0..1 maps to the phone page.
  final Rect rect;
  final VoidCallback onTap;
}

