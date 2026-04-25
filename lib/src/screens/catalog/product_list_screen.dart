import 'package:flutter/material.dart';

import '../../data/product_list_showcase.dart';
import '../../models/product.dart';
import '../../routing/app_router.dart';
import '../../widgets/atelier_image.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key, required this.category});

  final String category;

  static const int _kEditorialObjectTotal = 128;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final items = _luxuryItems.where((i) {
      if (category == 'All') return true;
      return i.product.category == category;
    }).toList();

    final title = category == 'All' ? 'LUXE' : category.toUpperCase();
    final objectLabel = category == 'All'
        ? '$_kEditorialObjectTotal OBJECTS'
        : '${items.length} OBJECTS';

    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            toolbarHeight: 80,
            automaticallyImplyLeading: false,
            backgroundColor: scheme.surface,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            title: Text(
              'ATELIER',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: 24,
                    fontWeight: FontWeight.w300,
                    letterSpacing: 9.6,
                    color: scheme.onSurface,
                  ),
            ),
            centerTitle: true,
            leading: IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: Icon(Icons.menu, color: scheme.primary),
              tooltip: 'Menu',
            ),
            actions: [
              IconButton(
                onPressed: () {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    AppRoutes.shell,
                    (_) => false,
                    arguments: const ShellArgs(initialIndex: 1),
                  );
                },
                icon: Icon(Icons.search, color: scheme.primary),
                tooltip: 'Search',
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CURATED SELECTION',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontSize: 12,
                          letterSpacing: 2.4,
                          fontWeight: FontWeight.w600,
                          color: scheme.primary,
                        ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    title,
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          fontSize: 48,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -1.0,
                          height: 1.05,
                          color: scheme.onSurface,
                        ),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        objectLabel,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                      Row(
                        children: [
                          _FilterSortButton(
                            icon: Icons.tune,
                            label: 'FILTER',
                            onTap: () {},
                          ),
                          const SizedBox(width: 8),
                          _FilterSortButton(
                            icon: Icons.swap_vert,
                            label: 'SORT',
                            onTap: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 48, 24, 120),
            sliver: SliverLayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.crossAxisExtent;
                final isWide = width >= 768;
                final gapX = isWide ? 48.0 : 16.0;
                final gapY = isWide ? 96.0 : 48.0;
                const columns = 2;
                final itemWidth = (width - gapX) / columns;
                final staggerOffset = isWide ? 64.0 : 0.0;

                Widget card(_LuxuryItem i, {required bool stagger}) {
                  return Padding(
                    padding: EdgeInsets.only(top: stagger ? staggerOffset : 0),
                    child: _ProductCard(
                      item: i,
                      width: itemWidth,
                      onTap: () {
                        Navigator.of(context).pushNamed(
                          AppRoutes.productDetails,
                          arguments: ProductDetailsArgs(product: i.product),
                        );
                      },
                    ),
                  );
                }

                final children = <Widget>[];
                for (var idx = 0; idx < items.length; idx++) {
                  if (idx == 4) {
                    children.add(
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: gapY * 0.5),
                        child: _FeaturedBanner(
                          onTap: () {},
                        ),
                      ),
                    );
                  }

                  final stagger = (idx % columns) == 1;
                  children.add(card(items[idx], stagger: stagger));
                }

                return SliverToBoxAdapter(
                  child: _EditorialGrid(
                    columns: columns,
                    gapX: gapX,
                    gapY: gapY,
                    children: children,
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

class _FilterSortButton extends StatelessWidget {
  const _FilterSortButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: scheme.onSurface),
              const SizedBox(width: 8),
              Text(
                label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 12,
                      letterSpacing: 2.4,
                      fontWeight: FontWeight.w600,
                      color: scheme.onSurface,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EditorialGrid extends StatelessWidget {
  const _EditorialGrid({
    required this.columns,
    required this.gapX,
    required this.gapY,
    required this.children,
  });

  final int columns;
  final double gapX;
  final double gapY;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    var row = <Widget>[];
    var countInRow = 0;

    for (final child in children) {
      if (child is Padding &&
          child.child is _FeaturedBanner) {
        if (row.isNotEmpty) {
          rows.add(_Row(columns: columns, gapX: gapX, children: row));
          row = [];
          countInRow = 0;
          rows.add(SizedBox(height: gapY));
        }
        rows.add(child);
        rows.add(SizedBox(height: gapY));
        continue;
      }

      row.add(child);
      countInRow++;
      if (countInRow == columns) {
        rows.add(_Row(columns: columns, gapX: gapX, children: row));
        rows.add(SizedBox(height: gapY));
        row = [];
        countInRow = 0;
      }
    }

    if (row.isNotEmpty) {
      rows.add(_Row(columns: columns, gapX: gapX, children: row));
    }

    return Column(children: rows);
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.columns, required this.gapX, required this.children});

  final int columns;
  final double gapX;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final rowChildren = <Widget>[];
    for (var i = 0; i < columns; i++) {
      final w = i < children.length ? children[i] : const SizedBox();
      rowChildren.add(Expanded(child: w));
      if (i != columns - 1) rowChildren.add(SizedBox(width: gapX));
    }
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: rowChildren);
  }
}

/// Headphones: ~brightness 0.75 + higher contrast (HTML `brightness-75 contrast-125`).
const ColorFilter _kHeadphoneTonal = ColorFilter.matrix(<double>[
  1.1 * 0.75, 0, 0, 0, 0,
  0, 1.1 * 0.75, 0, 0, 0,
  0, 0, 1.1 * 0.75, 0, 0,
  0, 0, 0, 1, 0,
]);

/// Sunglasses: slightly dimmer (HTML `brightness-90 contrast-110`).
const ColorFilter _kSunglassesTonal = ColorFilter.matrix(<double>[
  1.05 * 0.9, 0, 0, 0, 0,
  0, 1.05 * 0.9, 0, 0, 0,
  0, 0, 1.05 * 0.9, 0, 0,
  0, 0, 0, 1, 0,
]);

class _ProductCard extends StatelessWidget {
  const _ProductCard({
    required this.item,
    required this.width,
    required this.onTap,
  });

  final _LuxuryItem item;
  final double width;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    const tileBg = Color(0xFF1A1A1A);

    Widget imageLayer = AtelierImage(
      imageUrl: item.product.imageUrl,
      imageAsset: item.product.imageAsset,
      fit: BoxFit.cover,
      grayscale: true,
    );

    if (item.tonalFilter != null) {
      imageLayer = ColorFiltered(
        colorFilter: item.tonalFilter!,
        child: imageLayer,
      );
    }

    return SizedBox(
      width: width,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 3 / 4,
              child: ClipRRect(
                borderRadius: BorderRadius.zero,
                child: ColoredBox(
                  color: tileBg,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      imageLayer,
                      if (item.darkOverlay)
                        Container(color: Colors.black.withValues(alpha: 0.40)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              item.product.name.toUpperCase(),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontSize: 14,
                    letterSpacing: 0.6,
                    fontWeight: FontWeight.w500,
                    color: scheme.onSurface,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              item.subtitle.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontSize: 12,
                    letterSpacing: 0.8,
                    fontWeight: FontWeight.w300,
                    color: scheme.onSurface.withValues(alpha: 0.80),
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              '\$${item.product.price.toStringAsFixed(0)}',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: scheme.primary,
                    letterSpacing: -0.5,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeaturedBanner extends StatelessWidget {
  const _FeaturedBanner({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: const Color(0xFF1A1A1A),
      child: InkWell(
        onTap: onTap,
        child: AspectRatio(
          aspectRatio: 21 / 9,
          child: Stack(
            fit: StackFit.expand,
            children: [
              AtelierImage(
                imageUrl: kPlLivingRitualsBannerUrl,
                fit: BoxFit.cover,
                grayscale: true,
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.90),
                      Colors.black.withValues(alpha: 0.40),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.45, 1.0],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(32),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'THE COLLECTION',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontSize: 12,
                              letterSpacing: 4.8,
                              fontWeight: FontWeight.w700,
                              color: scheme.primary,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'LIVING RITUALS',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontSize: 24,
                              fontWeight: FontWeight.w300,
                              letterSpacing: 4.0,
                              color: scheme.onSurface,
                            ),
                      ),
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
}

class _LuxuryItem {
  const _LuxuryItem({
    required this.product,
    required this.subtitle,
    this.darkOverlay = true,
    this.tonalFilter,
  });

  final Product product;
  final String subtitle;
  final bool darkOverlay;
  final ColorFilter? tonalFilter;
}

final _luxuryItems = <_LuxuryItem>[
  _LuxuryItem(
    product: Product(
      id: 'l001',
      name: 'Nocturne Chronograph',
      category: 'Watches',
      price: 2450,
      imageUrl: kPlNocturneWatchUrl,
      description: 'A limited chronograph with a quiet, obsidian finish.',
      rating: 4.9,
    ),
    subtitle: 'Limited Edition',
    darkOverlay: false,
  ),
  _LuxuryItem(
    product: Product(
      id: 'l002',
      name: 'Essence de Noir',
      category: 'Fragrance',
      price: 380,
      imageUrl: kPlEssenceNoirUrl,
      description: 'A deep parfum composition with a clean, smoky edge.',
      rating: 4.8,
    ),
    subtitle: '50ML PARFUM',
  ),
  _LuxuryItem(
    product: Product(
      id: 'l003',
      name: 'Obsidian Briefcase',
      category: 'Handbags',
      price: 1120,
      imageUrl: kPlObsidianBriefcaseUrl,
      description: 'Italian leather. Structured silhouette. Minimal hardware.',
      rating: 4.7,
    ),
    subtitle: 'ITALIAN LEATHER',
  ),
  _LuxuryItem(
    product: Product(
      id: 'l004',
      name: 'H-01 Audio System',
      category: 'Accessories',
      price: 550,
      imageUrl: kPlHeadphonesUrl,
      description: 'Wireless hi‑res audio with studio‑grade comfort.',
      rating: 4.6,
    ),
    subtitle: 'WIRELESS HI-RES',
    tonalFilter: _kHeadphoneTonal,
  ),
  _LuxuryItem(
    product: Product(
      id: 'l005',
      name: 'Sable Silk Tie',
      category: 'Accessories',
      price: 195,
      imageUrl: kPlSilkTieUrl,
      description: 'Hand-rolled edge with subtle texture and soft sheen.',
      rating: 4.5,
    ),
    subtitle: 'HAND-ROLLED EDGE',
  ),
  _LuxuryItem(
    product: Product(
      id: 'l006',
      name: 'Void Opticals',
      category: 'Accessories',
      price: 320,
      imageUrl: kPlSunglassesUrl,
      description: 'UVA/UVB 400. Sharp lines. Quiet presence.',
      rating: 4.7,
    ),
    subtitle: 'UVA/UVB 400',
    tonalFilter: _kSunglassesTonal,
  ),
];
