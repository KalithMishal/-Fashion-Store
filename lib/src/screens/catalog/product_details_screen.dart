import 'package:flutter/material.dart';

import '../../data/product_detail_showcase.dart';
import '../../models/product.dart';
import '../../routing/app_router.dart';
import '../../state/app_scope.dart';
import '../../widgets/atelier_image.dart';

const Color _kMenuGold = Color(0xFFD4AF37);
const Color _kPageBg = Color(0xFF0A0A0A);
const Color _kSurfaceContainerLow = Color(0xFF1C1B1B);
const Color _kSurfaceContainerHigh = Color(0xFF2A2A2A);

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.product});

  final Product product;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  bool _wishlist = false;

  static const _reviewCount = 124;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final cart = AppScope.of(context).cart;
    final p = widget.product;
    final w = MediaQuery.sizeOf(context).width;
    final heroH = w >= 768 ? 751.0 : 618.0;
    final wide = w >= 900;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: _kPageBg,
      extendBody: true,
      body: Stack(
        fit: StackFit.expand,
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                toolbarHeight: 64,
                backgroundColor: scheme.surface,
                elevation: 0,
                surfaceTintColor: Colors.transparent,
                leading: IconButton(
                  icon: const Icon(Icons.menu),
                  color: _kMenuGold,
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
                title: Text(
                  'ATELIER',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 6.0,
                        color: scheme.onSurface,
                      ),
                ),
                centerTitle: true,
                actions: [
                  IconButton(
                    icon: const Icon(Icons.search),
                    color: _kMenuGold,
                    onPressed: () {
                      Navigator.of(context).pushNamedAndRemoveUntil(
                        AppRoutes.shell,
                        (_) => false,
                        arguments: const ShellArgs(initialIndex: 1),
                      );
                    },
                  ),
                ],
              ),
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: heroH,
                      width: double.infinity,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          AtelierImage(
                            imageUrl: p.imageUrl ??
                                (p.imageAsset != null ? null : kProductDetailHeroLuxeChronoUrl),
                            imageAsset: p.imageAsset,
                            fit: BoxFit.cover,
                          ),
                          Positioned.fill(
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    _kPageBg.withValues(alpha: 0.0),
                                    _kPageBg,
                                  ],
                                  stops: const [0.0, 0.35, 1.0],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Transform.translate(
                      offset: const Offset(0, -128),
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(24, 0, 24, wide ? 48 : 32),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'LIMITED EDITION',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    fontSize: 12,
                                    letterSpacing: 3.6,
                                    fontWeight: FontWeight.w600,
                                    color: scheme.primary,
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              p.name.toUpperCase(),
                              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                    fontSize: w >= 768 ? 56 : 48,
                                    fontWeight: FontWeight.w300,
                                    letterSpacing: -1.2,
                                    height: 1.0,
                                    color: scheme.onSurface,
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _formatPrice(p.price),
                              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                    fontSize: w >= 768 ? 48 : 36,
                                    fontWeight: FontWeight.w300,
                                    letterSpacing: -0.5,
                                    color: scheme.primary,
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                ...List.generate(5, (i) {
                                  final v = p.rating - i;
                                  final filled = v >= 1;
                                  final half = v > 0 && v < 1;
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 2),
                                    child: Icon(
                                      half
                                          ? Icons.star_half
                                          : filled
                                              ? Icons.star
                                              : Icons.star_border,
                                      size: 16,
                                      color: scheme.primary,
                                    ),
                                  );
                                }),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text.rich(
                                    TextSpan(
                                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                            fontSize: 12,
                                            letterSpacing: 1.6,
                                            color: scheme.onSurfaceVariant,
                                            fontWeight: FontWeight.w500,
                                          ),
                                      children: [
                                        TextSpan(
                                          text: '${p.rating.toStringAsFixed(1)}/5 ',
                                        ),
                                        TextSpan(
                                          text: 'FROM $_reviewCount REVIEWS',
                                          style: TextStyle(
                                            color: scheme.onSurfaceVariant.withValues(alpha: 0.50),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 48),
                            Divider(
                              height: 1,
                              thickness: 1,
                              color: scheme.outlineVariant.withValues(alpha: 0.15),
                            ),
                            const SizedBox(height: 48),
                            if (!wide)
                              _DetailBody(
                                scheme: scheme,
                                product: p,
                                mechanismUrl: kProductDetailMechanismUrl,
                              )
                            else
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 7,
                                    child: _DetailLeftColumn(scheme: scheme, product: p),
                                  ),
                                  const SizedBox(width: 48),
                                  Expanded(
                                    flex: 5,
                                    child: _DetailRightColumn(
                                      scheme: scheme,
                                      mechanismUrl: kProductDetailMechanismUrl,
                                    ),
                                  ),
                                ],
                              ),
                            SizedBox(height: 140 + bottomInset),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            left: 24,
            right: 24,
            bottom: bottomInset + 24,
            child: Row(
              children: [
                Material(
                  color: scheme.surfaceContainerHighest.withValues(alpha: 0.95),
                  shape: const CircleBorder(),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => setState(() => _wishlist = !_wishlist),
                    child: Container(
                      width: 56,
                      height: 56,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: scheme.outlineVariant.withValues(alpha: 0.20),
                        ),
                      ),
                      child: Icon(
                        _wishlist ? Icons.favorite : Icons.favorite_border,
                        color: scheme.primary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFFF2CA50), Color(0xFFD4AF37)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.60),
                          blurRadius: 50,
                          offset: const Offset(0, 20),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(999),
                        onTap: () {
                          cart.add(p);
                          Navigator.of(context).pushNamed(AppRoutes.cart);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'ADD TO CART',
                                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                      fontSize: 14,
                                      letterSpacing: 2.4,
                                      fontWeight: FontWeight.w800,
                                      color: scheme.onPrimary,
                                    ),
                              ),
                              const SizedBox(width: 12),
                              Icon(Icons.shopping_bag_outlined, color: scheme.onPrimary, size: 22),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _formatPrice(double price) {
    final s = price.toStringAsFixed(2);
    final parts = s.split('.');
    final intPart = parts[0];
    final dec = parts.length > 1 ? parts[1] : '00';
    final buf = StringBuffer('\$');
    for (var i = 0; i < intPart.length; i++) {
      if (i > 0 && (intPart.length - i) % 3 == 0) buf.write(',');
      buf.write(intPart[i]);
    }
    buf.write('.$dec');
    return buf.toString();
  }
}

class _DetailBody extends StatelessWidget {
  const _DetailBody({
    required this.scheme,
    required this.product,
    required this.mechanismUrl,
  });

  final ColorScheme scheme;
  final Product product;
  final String mechanismUrl;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _DetailLeftColumn(scheme: scheme, product: product),
        const SizedBox(height: 32),
        _DetailRightColumn(scheme: scheme, mechanismUrl: mechanismUrl),
      ],
    );
  }
}

class _DetailLeftColumn extends StatelessWidget {
  const _DetailLeftColumn({required this.scheme, required this.product});

  final ColorScheme scheme;
  final Product product;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final bodySize = w >= 768 ? 22.0 : 20.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _paragraph1(product),
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontSize: bodySize,
                fontWeight: FontWeight.w300,
                height: 1.6,
                color: scheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 24),
        Text(
          _paragraph2(product),
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontSize: bodySize,
                fontWeight: FontWeight.w300,
                height: 1.6,
                color: scheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 48),
        _AccordionSection(
          title: 'Material Specifications',
          initiallyExpanded: true,
          child: _SpecsTable(scheme: scheme),
        ),
        const SizedBox(height: 16),
        _AccordionSection(
          title: 'Materials & Care',
          initiallyExpanded: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'MAINTENANCE',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 10,
                      letterSpacing: 2.0,
                      fontWeight: FontWeight.w600,
                      color: scheme.onSurface,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Clean regularly with the provided microfiber cloth. Avoid exposure to extreme magnetic fields which may affect the automatic movement\'s precision.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 14,
                      height: 1.65,
                      fontWeight: FontWeight.w300,
                      color: scheme.onSurfaceVariant,
                    ),
              ),
              const SizedBox(height: 24),
              Text(
                'SERVICE INTERVAL',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 10,
                      letterSpacing: 2.0,
                      fontWeight: FontWeight.w600,
                      color: scheme.onSurface,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'We recommend a professional movement check every 3-5 years at an authorized ATELIER service center to maintain peak performance and water resistance seals.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 14,
                      height: 1.65,
                      fontWeight: FontWeight.w300,
                      color: scheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _AccordionSection(
          title: 'Shipping & Returns',
          initiallyExpanded: false,
          child: Text(
            'Complimentary white-glove delivery worldwide. Each timepiece is insured and tracked from our Zurich workshop to your doorstep. Returns accepted within 14 days of receipt in original condition.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 14,
                  height: 1.65,
                  fontWeight: FontWeight.w300,
                  color: scheme.onSurfaceVariant,
                ),
          ),
        ),
      ],
    );
  }

  static String _paragraph1(Product p) {
    if (p.description.length > 40) {
      return '${p.description.split('.').take(2).join('.').trim()}.';
    }
    return 'Crafted from high-density obsidian and hand-polished to a mirror finish, the ${p.name} represents the pinnacle of dark-aesthetic horology.';
  }

  static String _paragraph2(Product p) {
    return 'Every surface reflects a commitment to silent authority and precision engineering, creating a timepiece that transcends traditional luxury.';
  }
}

class _DetailRightColumn extends StatelessWidget {
  const _DetailRightColumn({
    required this.scheme,
    required this.mechanismUrl,
  });

  final ColorScheme scheme;
  final String mechanismUrl;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Opacity(
                  opacity: 0.80,
                  child: AtelierImage(
                    imageUrl: mechanismUrl,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 32),
        Row(
          children: [
            Expanded(
              child: _StatTile(
                icon: Icons.water_drop_outlined,
                label: '100M Water Resistant',
                scheme: scheme,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _StatTile(
                icon: Icons.timer_outlined,
                label: '72H Power Reserve',
                scheme: scheme,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AccordionSection extends StatefulWidget {
  const _AccordionSection({
    required this.title,
    required this.child,
    required this.initiallyExpanded,
  });

  final String title;
  final Widget child;
  final bool initiallyExpanded;

  @override
  State<_AccordionSection> createState() => _AccordionSectionState();
}

class _AccordionSectionState extends State<_AccordionSection> {
  late bool _open;

  @override
  void initState() {
    super.initState();
    _open = widget.initiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: _kSurfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: widget.initiallyExpanded,
          onExpansionChanged: (v) => setState(() => _open = v),
          tilePadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          childrenPadding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          title: Text(
            widget.title.toUpperCase(),
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: 14,
                  letterSpacing: 2.4,
                  fontWeight: FontWeight.w500,
                  color: scheme.onSurface,
                ),
          ),
          trailing: AnimatedRotation(
            turns: _open ? 0.5 : 0,
            duration: const Duration(milliseconds: 200),
            child: Icon(Icons.expand_more, color: scheme.primary, size: 28),
          ),
          children: [widget.child],
        ),
      ),
    );
  }
}

class _SpecsTable extends StatelessWidget {
  const _SpecsTable({required this.scheme});

  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    Widget row(String k, String v) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.10)),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    k,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                          color: scheme.onSurfaceVariant,
                        ),
                  ),
                ),
                Expanded(
                  child: Text(
                    v,
                    textAlign: TextAlign.right,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                          color: scheme.onSurface,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        row('Case Material', 'Polished Volcanic Obsidian'),
        row('Glass', 'Sapphire Crystal with AR Coating'),
        row('Movement', 'Swiss-made Automatic Caliber 7'),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.label,
    required this.scheme,
  });

  final IconData icon;
  final String label;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: _kSurfaceContainerHigh,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: scheme.primary, size: 24),
          const SizedBox(height: 8),
          Text(
            label.toUpperCase(),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontSize: 10,
                  letterSpacing: 2.4,
                  fontWeight: FontWeight.w500,
                  color: scheme.onSurface,
                ),
          ),
        ],
      ),
    );
  }
}
