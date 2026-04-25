import 'package:flutter/material.dart';

import '../../data/ar_fitting_room_showcase.dart';
import '../../models/product.dart';
import '../../routing/app_router.dart';
import '../../state/app_scope.dart';
import '../../widgets/atelier_image.dart';

const Color _kGlassFill = Color(0xCC353534);
const Color _kCameraGold = Color(0xFFF2CA50);
const Color _kDockMuted = Color(0xFFAAAAAA);

class ArFittingRoomScreen extends StatefulWidget {
  const ArFittingRoomScreen({super.key, required this.product});

  final Product product;

  @override
  State<ArFittingRoomScreen> createState() => _ArFittingRoomScreenState();
}

class _ArFittingRoomScreenState extends State<ArFittingRoomScreen>
    with SingleTickerProviderStateMixin {
  double _scale = 0.66;
  int _selected = 0;

  late final AnimationController _pulse;

  static const _variantTitles = [
    'The Eclipse Gold',
    'Silver Chronograph',
    'Minimal Mesh',
    'Rose Dress',
  ];

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  String _overlayImageUrl() {
    if (_selected == 0) return kArWatchOverlayGoldUrl;
    return kArCarouselThumbUrls[_selected.clamp(0, kArCarouselThumbUrls.length - 1)];
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final cart = AppScope.of(context).cart;
    final priceText = _formatPrice(widget.product.price);

    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: AtelierImage(
              imageUrl: kArCameraBackgroundUrl,
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF131313).withValues(alpha: 0.40),
                    Colors.transparent,
                    Colors.transparent,
                    const Color(0xFF131313).withValues(alpha: 0.80),
                  ],
                  stops: const [0.0, 0.20, 0.80, 1.0],
                ),
              ),
            ),
          ),

          // Center AR watch overlay.
          IgnorePointer(
            child: Center(
              child: SizedBox(
                width: 256,
                height: 256,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedBuilder(
                      animation: _pulse,
                      builder: (context, child) {
                        return Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: scheme.primary.withValues(
                                alpha: 0.12 + (_pulse.value * 0.12),
                              ),
                              width: 1,
                            ),
                          ),
                        );
                      },
                    ),
                    Positioned(
                      top: 0,
                      left: 0,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(color: scheme.primary, width: 2),
                            left: BorderSide(color: scheme.primary, width: 2),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: scheme.primary, width: 2),
                            right: BorderSide(color: scheme.primary, width: 2),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 28,
                      child: Container(
                        width: 128,
                        height: 16,
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.40),
                          borderRadius: BorderRadius.circular(100),
                          boxShadow: [
                            BoxShadow(
                              color: scheme.primary.withValues(alpha: 0.15),
                              blurRadius: 24,
                              spreadRadius: 8,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Transform.scale(
                      scale: 0.72 + (_scale * 0.55),
                      child: Container(
                        width: 192,
                        height: 192,
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: scheme.primary.withValues(alpha: 0.40),
                              blurRadius: 30,
                              spreadRadius: 0,
                            ),
                          ],
                        ),
                        child: AtelierImage(
                          imageUrl: _overlayImageUrl(),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                SizedBox(
                  height: 56,
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.menu, color: scheme.primary),
                      ),
                      Expanded(
                        child: Text(
                          'ATELIER',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontSize: 20,
                                fontWeight: FontWeight.w300,
                                letterSpacing: 8.0,
                                color: scheme.onSurface,
                              ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: Icon(Icons.close, color: scheme.primary),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(32, 8, 32, 0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'IN FOCUS',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    fontSize: 10,
                                    letterSpacing: 2.0,
                                    fontWeight: FontWeight.w700,
                                    color: scheme.primary,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _variantTitles[_selected],
                              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                    fontSize: 30,
                                    fontWeight: FontWeight.w300,
                                    letterSpacing: -0.5,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Limited Edition Series V-0892',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                    fontWeight: FontWeight.w300,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      _GlassCircleButton(icon: Icons.share, onTap: () {}),
                      const SizedBox(width: 12),
                      _GlassCircleButton(icon: Icons.favorite_border, onTap: () {}),
                    ],
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: EdgeInsets.fromLTRB(24, 0, 24, MediaQuery.paddingOf(context).bottom + 100),
                  child: Column(
                    children: [
                      _ScaleSlider(
                        value: _scale,
                        onChanged: (v) => setState(() => _scale = v),
                      ),
                      const SizedBox(height: 28),
                      _Carousel(
                        selected: _selected,
                        onSelect: (i) => setState(() => _selected = i),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: _GoldPillButton(
                              label: 'PURCHASE NOW — $priceText',
                              icon: Icons.shopping_cart_outlined,
                              onTap: () {
                                cart.add(widget.product);
                                Navigator.of(context).pushNamed(AppRoutes.cart);
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          _GlassCircleButton(
                            icon: Icons.photo_camera_outlined,
                            onTap: () {},
                            size: 64,
                            bordered: true,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 8,
            child: SafeArea(
              top: false,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Material(
                      color: const Color(0xEB353534),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.20)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _DockIcon(
                              icon: Icons.home_outlined,
                              active: false,
                              onTap: () {
                                Navigator.of(context).pushNamedAndRemoveUntil(
                                  AppRoutes.shell,
                                  (_) => false,
                                  arguments: const ShellArgs(initialIndex: 0),
                                );
                              },
                            ),
                            _DockIcon(
                              icon: Icons.lock_outline,
                              active: false,
                              onTap: () => Navigator.of(context).pushNamed(AppRoutes.vault),
                            ),
                            _DockIcon(icon: Icons.view_in_ar, active: true, onTap: () {}),
                            _DockIcon(
                              icon: Icons.support_agent_outlined,
                              active: false,
                              onTap: () => Navigator.of(context).pushNamed(AppRoutes.concierge),
                            ),
                            _DockIcon(
                              icon: Icons.workspace_premium_outlined,
                              active: false,
                              onTap: () => Navigator.of(context).pushNamed(AppRoutes.membership),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static String _formatPrice(double price) {
    final s = price.toStringAsFixed(0);
    final buf = StringBuffer(r'$');
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }
}

class _GlassCircleButton extends StatelessWidget {
  const _GlassCircleButton({
    required this.icon,
    required this.onTap,
    this.size = 48,
    this.bordered = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final bool bordered;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final fill = bordered ? const Color(0xFF4A4A49) : _kGlassFill;
    return Material(
      color: fill,
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: bordered
                ? Border.all(color: scheme.primary.withValues(alpha: 0.30))
                : null,
          ),
          child: Icon(icon, color: scheme.onSurface, size: size > 52 ? 26 : 22),
        ),
      ),
    );
  }
}

class _GoldPillButton extends StatelessWidget {
  const _GoldPillButton({required this.label, required this.icon, required this.onTap});

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF2CA50), Color(0xFFD4AF37)],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.50),
            blurRadius: 40,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: scheme.onPrimary, size: 22),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          letterSpacing: 1.6,
                          fontWeight: FontWeight.w800,
                          color: scheme.onPrimary,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ScaleSlider extends StatelessWidget {
  const _ScaleSlider({required this.value, required this.onChanged});

  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 320),
        padding: const EdgeInsets.fromLTRB(28, 20, 28, 16),
        decoration: BoxDecoration(
          color: _kGlassFill,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              top: -18,
              left: 0,
              right: 0,
              child: Text(
                'SCALE',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 10,
                      letterSpacing: 3.2,
                      fontWeight: FontWeight.w700,
                      color: scheme.onSurfaceVariant,
                    ),
              ),
            ),
            Row(
              children: [
                Icon(Icons.remove, size: 18, color: scheme.onSurfaceVariant),
                const SizedBox(width: 16),
                Expanded(
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 2,
                      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
                      activeTrackColor: _kCameraGold,
                      inactiveTrackColor: scheme.onSurface.withValues(alpha: 0.30),
                      thumbColor: scheme.onSurface,
                      overlayShape: SliderComponentShape.noOverlay,
                    ),
                    child: Slider(
                      min: 0.0,
                      max: 1.0,
                      value: value,
                      onChanged: onChanged,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Icon(Icons.add, size: 18, color: scheme.onSurfaceVariant),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Carousel extends StatelessWidget {
  const _Carousel({required this.selected, required this.onSelect});

  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: 104,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        itemCount: kArCarouselThumbUrls.length,
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final isActive = index == selected;
          return GestureDetector(
            onTap: () => onSelect(index),
            child: AnimatedScale(
              scale: isActive ? 1.08 : 1.0,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 96,
                height: 96,
                padding: EdgeInsets.all(isActive ? 3 : 5),
                decoration: BoxDecoration(
                  color: isActive ? scheme.primary : _kGlassFill,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Opacity(
                    opacity: isActive ? 1 : 0.60,
                    child: AtelierImage(
                      imageUrl: kArCarouselThumbUrls[index],
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _DockIcon extends StatelessWidget {
  const _DockIcon({required this.icon, required this.active, required this.onTap});

  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: SizedBox(
        width: 44,
        height: 44,
        child: Icon(
          icon,
          color: active ? scheme.primary : _kDockMuted,
          size: active ? 28 : 24,
        ),
      ),
    );
  }
}
