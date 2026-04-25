import 'package:flutter/material.dart';

import '../../data/home_showcase.dart';
import '../../models/product.dart';
import '../../routing/app_router.dart';
import '../../widgets/atelier_image.dart';
import '../../widgets/atelier_side_menu.dart';

/// Horizontal list height must fit: 3:4 image + gap + title/price/rating row (with line metrics).
const double _kNewArrivalCardWidth = 256;
const double _kNewArrivalsRowHeight =
    _kNewArrivalCardWidth * 4 / 3 + 24 + 58;

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final arrivals = kHomeArrivalShowcase;

    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            toolbarHeight: 60,
            backgroundColor: const Color(0xFF131313),
            elevation: 0,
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
            leading: IconButton(
              onPressed: () => AtelierSideMenu.show(context),
              icon: Icon(Icons.menu, color: scheme.primary),
              tooltip: 'Menu',
            ),
            actions: [
              IconButton(
                tooltip: 'Search',
                onPressed: () {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    AppRoutes.shell,
                    (_) => false,
                    arguments: const ShellArgs(initialIndex: 1),
                  );
                },
                icon: Icon(Icons.search, color: scheme.primary),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: _Hero(
              imageUrl: kHomeHeroImageUrl,
              onExplore: () {
                Navigator.of(context).pushNamed(
                  AppRoutes.productList,
                  arguments: const ProductListArgs(category: 'All'),
                );
              },
            ),
          ),
          const SliverToBoxAdapter(child: _FlashSaleBanner()),
          SliverToBoxAdapter(
            child: _NewArrivalsSection(
              products: arrivals,
              onViewAll: () {
                Navigator.of(context).pushNamed(
                  AppRoutes.productList,
                  arguments: const ProductListArgs(category: 'All'),
                );
              },
              onTapProduct: (p) {
                Navigator.of(context).pushNamed(
                  AppRoutes.productDetails,
                  arguments: ProductDetailsArgs(product: p),
                );
              },
            ),
          ),
          SliverToBoxAdapter(
            child: _DepartmentsSection(
              onTap: (category) {
                Navigator.of(context).pushNamed(
                  AppRoutes.productList,
                  arguments: ProductListArgs(category: category),
                );
              },
            ),
          ),
          const SliverToBoxAdapter(child: _TrendsSection()),
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({
    required this.imageUrl,
    required this.onExplore,
  });

  final String imageUrl;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final h = MediaQuery.sizeOf(context).height * 0.70;

    return SizedBox(
      height: h,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(color: const Color(0xFF0E0E0E)),
          Opacity(
            opacity: 0.60,
            child: AtelierImage(
              imageUrl: imageUrl,
              fit: BoxFit.cover,
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  const Color(0xFF131313),
                  const Color(0xFF131313).withValues(alpha: 0.40),
                  Colors.transparent,
                ],
                stops: const [0.0, 0.45, 1.0],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(32, 0, 32, 48),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'LIMITED RELEASE',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            fontSize: 12,
                            letterSpacing: 2.4,
                            fontWeight: FontWeight.w600,
                            color: scheme.primary,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'THE GOLDEN\nHOUR.',
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            fontSize: 48,
                            height: 0.9,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1.2,
                            color: scheme.onSurface,
                          ),
                    ),
                    const SizedBox(height: 32),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: scheme.primary,
                        foregroundColor: scheme.onPrimary,
                        shape: const StadiumBorder(),
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                      ),
                      onPressed: onExplore,
                      child: Text(
                        'EXPLORE COLLECTION',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontSize: 12,
                              letterSpacing: 3.6,
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FlashSaleBanner extends StatelessWidget {
  const _FlashSaleBanner();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        border: Border(
          top: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.3)),
          bottom: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.3)),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const _PulseDot(),
              const SizedBox(width: 10),
              Text(
                'LIMITED TIME FLASH SALE',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 10,
                      letterSpacing: 3.0,
                      fontWeight: FontWeight.w800,
                      color: scheme.primary,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const _CountdownItem(value: '12', unit: 'HRS'),
              _Colon(color: scheme.onSurface.withValues(alpha: 0.45)),
              const _CountdownItem(value: '45', unit: 'MIN'),
              _Colon(color: scheme.onSurface.withValues(alpha: 0.45)),
              const _CountdownItem(value: '22', unit: 'SEC'),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Up to 20% Off Selection Essentials',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontSize: 10,
                  letterSpacing: 1.2,
                  color: scheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }
}

class _PulseDot extends StatefulWidget {
  const _PulseDot();

  @override
  State<_PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<_PulseDot> with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final t = 0.65 + (_c.value * 0.35);
        return Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: const Color(0xFFEF4444).withValues(alpha: t),
            shape: BoxShape.circle,
          ),
        );
      },
    );
  }
}

class _CountdownItem extends StatelessWidget {
  const _CountdownItem({required this.value, required this.unit});

  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final onVar = Theme.of(context).colorScheme.onSurfaceVariant;
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.6,
                color: const Color(0xFFD4AF37),
              ),
        ),
        const SizedBox(height: 2),
        Text(
          unit,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontSize: 8,
                letterSpacing: 2.4,
                color: onVar,
              ),
        ),
      ],
    );
  }
}

class _Colon extends StatelessWidget {
  const _Colon({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Text(
        ':',
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w300,
            ),
      ),
    );
  }
}

class _NewArrivalsSection extends StatelessWidget {
  const _NewArrivalsSection({
    required this.products,
    required this.onViewAll,
    required this.onTapProduct,
  });

  final List<Product> products;
  final VoidCallback onViewAll;
  final void Function(Product product) onTapProduct;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(top: 80),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'New Arrivals',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Curated for the modern minimalist',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
                Tooltip(
                  message: 'View all new arrivals',
                  child: InkWell(
                    onTap: onViewAll,
                    borderRadius: BorderRadius.circular(4),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                      child: Text(
                        'VIEW ALL',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontSize: 10,
                              letterSpacing: 2.6,
                              fontWeight: FontWeight.w800,
                              color: scheme.onSurface,
                              decoration: TextDecoration.underline,
                              decorationColor: scheme.primary,
                            ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: _kNewArrivalsRowHeight,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              separatorBuilder: (_, i) => const SizedBox(width: 24),
              itemBuilder: (context, index) {
                final p = products[index];
                return _ArrivalCard(
                  imageUrl: p.imageUrl,
                  imageAsset: p.imageAsset,
                  name: p.name.toUpperCase(),
                  price: '\$${p.price.toStringAsFixed(0)}',
                  rating: p.rating.toStringAsFixed(1),
                  onTap: () => onTapProduct(p),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ArrivalCard extends StatelessWidget {
  const _ArrivalCard({
    this.imageUrl,
    this.imageAsset,
    required this.name,
    required this.price,
    required this.rating,
    required this.onTap,
  });

  final String? imageUrl;
  final String? imageAsset;
  final String name;
  final String price;
  final String rating;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: _kNewArrivalCardWidth,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 3 / 4,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: AtelierImage(
                  imageUrl: imageUrl,
                  imageAsset: imageAsset,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              height: 1.2,
                              letterSpacing: 1.8,
                              fontWeight: FontWeight.w600,
                              color: scheme.onSurface,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        price,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              height: 1.2,
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      rating,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            height: 1.2,
                            color: scheme.primary,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(width: 2),
                    Icon(Icons.star, size: 14, color: scheme.primary),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DepartmentsSection extends StatelessWidget {
  const _DepartmentsSection({required this.onTap});

  final void Function(String category) onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    Widget tile({
      required String title,
      required String imageUrl,
      required double height,
      double titleSize = 18,
      bool showCta = false,
      double gradientBottomAlpha = 0.80,
    }) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: () => onTap(title),
          child: SizedBox(
            height: height,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Opacity(
                  opacity: 0.6,
                  child: AtelierImage(imageUrl: imageUrl, fit: BoxFit.cover),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withValues(alpha: gradientBottomAlpha),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title.toUpperCase(),
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontSize: titleSize,
                                fontWeight: FontWeight.w300,
                                letterSpacing: titleSize >= 28 ? 3.2 : 4.0,
                              ),
                        ),
                        if (showCta) ...[
                          const SizedBox(height: 6),
                          Text(
                            'SHOP THE EDIT →',
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                  letterSpacing: 3.0,
                                  fontWeight: FontWeight.w800,
                                  color: scheme.primary,
                                ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 96, 32, 0),
      child: Column(
        children: [
          Text(
            'CURATED DEPARTMENTS',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  letterSpacing: 4.0,
                  fontWeight: FontWeight.w800,
                  color: scheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 18),
          tile(
            title: 'Watches',
            imageUrl: kDeptWatchesUrl,
            height: 450,
            titleSize: 30,
            showCta: true,
            gradientBottomAlpha: 0.80,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: tile(
                  title: 'Handbags',
                  imageUrl: kDeptHandbagsUrl,
                  height: 300,
                  titleSize: 18,
                  gradientBottomAlpha: 0.60,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: tile(
                  title: 'Jewelry',
                  imageUrl: kDeptJewelryUrl,
                  height: 300,
                  titleSize: 18,
                  gradientBottomAlpha: 0.60,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TrendsSection extends StatelessWidget {
  const _TrendsSection();

  static const List<(String label, String imageUrl)> _trends = [
    ('Avant-Garde', kTrendAvantUrl),
    ('The Executive', kTrendExecutiveUrl),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(top: 96, bottom: 80),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              children: [
                Text(
                  'THE TRENDS',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.4,
                      ),
                ),
                const SizedBox(height: 8),
                Container(width: 48, height: 1, color: scheme.primary),
              ],
            ),
          ),
          const SizedBox(height: 40),
          SizedBox(
            height: 320,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              scrollDirection: Axis.horizontal,
              itemCount: _trends.length,
              separatorBuilder: (_, i) => const SizedBox(width: 16),
              itemBuilder: (context, index) {
                final t = _trends[index];
                return SizedBox(
                  width: 288,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        AtelierImage(imageUrl: t.$2, fit: BoxFit.cover),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.80),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(24),
                          child: Align(
                            alignment: Alignment.bottomLeft,
                            child: Text(
                              t.$1.toUpperCase(),
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    fontSize: 14,
                                    letterSpacing: 2.6,
                                    fontWeight: FontWeight.w800,
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

