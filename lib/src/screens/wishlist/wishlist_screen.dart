import 'package:flutter/material.dart';

import '../../data/wishlist_showcase.dart';
import '../../models/product.dart';
import '../../routing/app_router.dart';
import '../../state/app_scope.dart';
import '../../state/cart_controller.dart';
import '../../widgets/atelier_image.dart';
import '../../widgets/atelier_side_menu.dart';

const Color _kMenuSearchGold = Color(0xFFD4AF37);
const Color _kWishlistCardSurface = Color(0xFF201F1F);

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  final List<_WishlistItem> _items = List.of(_wishlistSeed);

  List<Widget> _buildWishlistCards(BuildContext context, CartController cart) {
    final out = <Widget>[];
    for (var i = 0; i < _items.length; i++) {
      final item = _items[i];
      out.add(
        _WishlistCard(
          key: ValueKey(item.product.id),
          item: item,
          onRemove: () => setState(() => _items.remove(item)),
          onAddToCart: () {
            cart.add(item.product);
            Navigator.of(context).pushNamed(AppRoutes.cart);
          },
        ),
      );
      if (i < _items.length - 1) {
        out.add(const SizedBox(height: 48));
      }
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final cart = AppScope.of(context).cart;

    return Scaffold(
      backgroundColor: scheme.surface,
      appBar: AppBar(
        toolbarHeight: 72,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(
            height: 1,
            thickness: 1,
            color: scheme.outlineVariant.withValues(alpha: 0.20),
          ),
        ),
        leading: IconButton(
          onPressed: () => AtelierSideMenu.show(context),
          icon: const Icon(Icons.menu),
          color: _kMenuSearchGold,
          tooltip: 'Menu',
        ),
        title: Text(
          'ATELIER',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: 8.0,
                color: scheme.onSurface,
              ),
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
            icon: const Icon(Icons.search),
            color: _kMenuSearchGold,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 120),
        children: [
          _TitleBlock(scheme: scheme),
          const SizedBox(height: 64),
          if (_items.isEmpty)
            _EmptyState(scheme: scheme)
          else
            ..._buildWishlistCards(context, cart),
          Padding(
            padding: const EdgeInsets.only(top: 48),
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.10)),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 64),
                child: Center(
                  child: Text(
                    'END OF CURATED LIST',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontSize: 10.5,
                          letterSpacing: 4.0,
                          fontWeight: FontWeight.w700,
                          color: scheme.onSurfaceVariant.withValues(alpha: 0.40),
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
}

class _TitleBlock extends StatelessWidget {
  const _TitleBlock({required this.scheme});

  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(width: 2, color: scheme.primary),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'WISHLIST',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontSize: 56,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1.5,
                        height: 1.0,
                        color: scheme.onSurface,
                      ),
                ),
                const SizedBox(height: 16),
                Text(
                  'A CURATED SELECTION OF YOUR FUTURE ACQUISITIONS.',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontSize: 14,
                        letterSpacing: 3.5,
                        fontWeight: FontWeight.w300,
                        color: scheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WishlistCard extends StatelessWidget {
  const _WishlistCard({
    super.key,
    required this.item,
    required this.onRemove,
    required this.onAddToCart,
  });

  final _WishlistItem item;
  final VoidCallback onRemove;
  final VoidCallback onAddToCart;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: Material(
        color: _kWishlistCardSurface,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.10)),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 720;
                final image = _CardImage(
                  imageUrl: item.product.imageUrl,
                  imageAsset: item.product.imageAsset,
                  perfumeLook: item.perfumeLook,
                );

                final content = _CardContent(
                  item: item,
                  onAddToCart: onAddToCart,
                );

                if (!wide) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: 384, child: image),
                      content,
                    ],
                  );
                }

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: constraints.maxWidth * 0.40,
                      height: 384,
                      child: image,
                    ),
                    Expanded(child: content),
                  ],
                );
              },
            ),
            Positioned(
              top: 16,
              right: 16,
              child: Material(
                color: scheme.surface.withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(4),
                child: InkWell(
                  onTap: onRemove,
                  borderRadius: BorderRadius.circular(4),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Icon(Icons.close, size: 20, color: scheme.onSurface),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardImage extends StatelessWidget {
  const _CardImage({
    this.imageUrl,
    this.imageAsset,
    this.perfumeLook = false,
  });

  final String? imageUrl;
  final String? imageAsset;
  final bool perfumeLook;

  @override
  Widget build(BuildContext context) {
    Widget img = AtelierImage(
      imageUrl: imageUrl,
      imageAsset: imageAsset,
      fit: BoxFit.cover,
    );

    if (perfumeLook) {
      img = ColorFiltered(
        colorFilter: const ColorFilter.matrix(<double>[
          0.72, 0.08, 0.08, 0, 0,
          0.08, 0.72, 0.08, 0, 0,
          0.08, 0.08, 0.72, 0, 0,
          0, 0, 0, 1, 0,
        ]),
        child: img,
      );
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        img,
        if (perfumeLook)
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 1.05,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.70),
                ],
                stops: const [0.40, 1.0],
              ),
            ),
          ),
      ],
    );
  }
}

class _CardContent extends StatelessWidget {
  const _CardContent({required this.item, required this.onAddToCart});

  final _WishlistItem item;
  final VoidCallback onAddToCart;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(40, 40, 56, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  item.product.name.toUpperCase(),
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.2,
                        height: 1.2,
                        color: scheme.onSurface,
                      ),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                height: 28,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.30)),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.star, size: 14, color: scheme.primary),
                    const SizedBox(width: 4),
                    Text(
                      item.rating.toStringAsFixed(1),
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: scheme.onSurfaceVariant,
                            height: 1.0,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            item.description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 14,
                  height: 1.65,
                  fontWeight: FontWeight.w300,
                  color: scheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 32),
          Divider(height: 1, color: scheme.outlineVariant.withValues(alpha: 0.10)),
          const SizedBox(height: 32),
          LayoutBuilder(
            builder: (context, constraints) {
              final narrow = constraints.maxWidth < 360;
              final price = Text(
                _formatPrice(item.product.price),
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontSize: 30,
                      fontWeight: FontWeight.w300,
                      letterSpacing: -0.8,
                      color: scheme.primary,
                    ),
              );

              final button = SizedBox(
                width: narrow ? double.infinity : null,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: scheme.primary,
                    foregroundColor: scheme.onPrimary,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                  ),
                  onPressed: onAddToCart,
                  child: Text(
                    'ADD TO CART',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontSize: 12,
                          letterSpacing: 2.4,
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                ),
              );

              if (narrow) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    price,
                    const SizedBox(height: 24),
                    button,
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: price),
                  button,
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

String _formatPrice(double value) {
  final s = value.toStringAsFixed(0);
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    final fromEnd = s.length - i;
    if (i > 0 && fromEnd % 3 == 0) buf.write(',');
    buf.write(s[i]);
  }
  return '\$$buf';
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.scheme});
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: [
          Icon(Icons.favorite, size: 52, color: scheme.primary.withValues(alpha: 0.7)),
          const SizedBox(height: 12),
          Text(
            'Your wishlist is empty',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(
            'Add items you love, and they will appear here.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _WishlistItem {
  const _WishlistItem({
    required this.product,
    required this.rating,
    required this.description,
    this.perfumeLook = false,
  });

  final Product product;
  final double rating;
  final String description;
  final bool perfumeLook;
}

final _wishlistSeed = <_WishlistItem>[
  _WishlistItem(
    product: Product(
      id: 'w001',
      name: 'Vanguard Heritage Chrono',
      category: 'Watches',
      price: 24500,
      imageUrl: kWishlistVanguardWatchUrl,
      description: 'Hand-crafted 18k yellow gold casing with a bespoke crocodile leather strap.',
      rating: 4.9,
    ),
    rating: 4.9,
    description:
        'Hand-crafted 18k yellow gold casing with a bespoke crocodile leather strap. Features an intricate open-heart movement display.',
  ),
  _WishlistItem(
    product: Product(
      id: 'w002',
      name: 'Noir Signature Carryall',
      category: 'Handbags',
      price: 4200,
      imageUrl: kWishlistNoirCarryallUrl,
      description: 'Italian calfskin leather with hand-painted edges and minimal hardware.',
      rating: 4.8,
    ),
    rating: 4.8,
    description:
        'Italian calfskin leather with hand-painted edges and 24k gold-plated solid brass hardware. The epitome of modern elegance.',
  ),
  _WishlistItem(
    product: Product(
      id: 'w003',
      name: 'Obsidian Pure Extract',
      category: 'Fragrance',
      price: 850,
      imageUrl: kWishlistObsidianPerfumeUrl,
      description: 'A dark blend of oud wood, rare spices, and Bulgarian rose.',
      rating: 4.7,
    ),
    rating: 4.7,
    description:
        'A dark, mysterious blend of oud wood, rare spices, and Bulgarian rose. Encased in a hand-blown crystal flacon.',
    perfumeLook: true,
  ),
];
