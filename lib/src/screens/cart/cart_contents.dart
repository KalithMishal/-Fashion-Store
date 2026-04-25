import 'package:flutter/material.dart';

import '../../data/cart_showcase.dart';
import '../../routing/app_router.dart';
import '../../state/cart_controller.dart';
import '../../widgets/atelier_image.dart';

class CartContents extends StatelessWidget {
  const CartContents({
    super.key,
    required this.cart,
    required this.showCheckoutButton,
  });

  final CartController cart;
  final bool showCheckoutButton;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: cart,
      builder: (context, _) {
        if (cart.lines.isEmpty) {
          return _EmptyCart(onGoHome: () {
            Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.shell, (_) => false);
          });
        }

        final subtotal = cart.subtotal;
        final shipping = 0.0; // "Complimentary"
        final tax = subtotal * 0.08; // est. 8% (UI only)
        final total = subtotal + shipping + tax;

        final scheme = Theme.of(context).colorScheme;

        return Stack(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 400),
              children: [
                Container(
                  height: 80,
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).maybePop(),
                        icon: Icon(Icons.menu, color: scheme.primary),
                        tooltip: 'Menu',
                      ),
                      Expanded(
                        child: Text(
                          'ATELIER',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontSize: 24,
                                letterSpacing: 9.6,
                                fontWeight: FontWeight.w300,
                              ),
                        ),
                      ),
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
                ),
                Text(
                  'CART',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontSize: 56,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1.1,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${cart.lines.length} curated piece${cart.lines.length == 1 ? '' : 's'} selected',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        letterSpacing: 2.0,
                        fontWeight: FontWeight.w600,
                        color: scheme.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 18),
                for (final line in cart.lines) ...[
                  _CartLineCard(
                    line: line,
                    onDec: () => cart.setQuantity(line.product, line.quantity - 1),
                    onInc: () => cart.setQuantity(line.product, line.quantity + 1),
                    onRemove: () => cart.remove(line.product),
                  ),
                  const SizedBox(height: 14),
                ],
                const SizedBox(height: 12),
                Text(
                  'COMPLETE THE LOOK',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        letterSpacing: 2.4,
                        fontWeight: FontWeight.w800,
                        color: scheme.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 10),
                const _CompleteTheLook(),
              ],
            ),
            Positioned(
              left: 24,
              right: 24,
              bottom: MediaQuery.paddingOf(context).bottom + 18,
              child: _SummaryPanel(
                subtotal: subtotal,
                shipping: shipping,
                tax: tax,
                total: total,
                onCheckout: showCheckoutButton
                    ? () => Navigator.of(context).pushNamed(AppRoutes.checkout)
                    : null,
              ),
            ),

            // Bottom dock (refined HTML). Solid translucency (no blur) for Windows sharpness.
            Positioned(
              left: 0,
              right: 0,
              bottom: 10,
              child: SafeArea(
                top: false,
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Material(
                        color: const Color(0xFF2A2A2A).withValues(alpha: 0.85),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                          side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.10)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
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
                                icon: Icons.grid_view,
                                active: false,
                                onTap: () {
                                  Navigator.of(context).pushNamed(
                                    AppRoutes.productList,
                                    arguments: const ProductListArgs(category: 'All'),
                                  );
                                },
                              ),
                              _DockIcon(
                                icon: Icons.shopping_bag,
                                active: true,
                                onTap: () {},
                              ),
                              _DockIcon(
                                icon: Icons.person_outline,
                                active: false,
                                onTap: () {
                                  Navigator.of(context).pushNamedAndRemoveUntil(
                                    AppRoutes.shell,
                                    (_) => false,
                                    arguments: const ShellArgs(initialIndex: 3),
                                  );
                                },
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
        );
      },
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart({required this.onGoHome});
  final VoidCallback onGoHome;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.shopping_bag_outlined, size: 56, color: scheme.primary),
            const SizedBox(height: 12),
            Text(
              'Your cart is empty',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(
              'Browse products and add curated pieces.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: onGoHome,
              child: const Text('Go to Home'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartLineCard extends StatelessWidget {
  const _CartLineCard({
    required this.line,
    required this.onDec,
    required this.onInc,
    required this.onRemove,
  });

  final CartLine line;
  final VoidCallback onDec;
  final VoidCallback onInc;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1B1B).withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Container(
                width: 128,
                height: 160,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      scheme.surfaceContainerHighest.withValues(alpha: 0.8),
                      scheme.surface,
                    ],
                  ),
                ),
                child: AtelierImage(
                  imageUrl: line.product.imageUrl,
                  imageAsset: line.product.imageAsset,
                  fit: BoxFit.cover,
                  grayscale: true,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        line.product.name.toUpperCase(),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.2,
                              height: 1.15,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${line.product.category} / Curated Edition',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: scheme.surfaceContainerHighest.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.18)),
                        ),
                        child: Row(
                          children: [
                            _QtyBtn(icon: Icons.remove, onTap: onDec),
                            const SizedBox(width: 14),
                            Text(
                              line.quantity.toString().padLeft(2, '0'),
                              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                    fontWeight: FontWeight.w900,
                                  ),
                            ),
                            const SizedBox(width: 14),
                            _QtyBtn(icon: Icons.add, onTap: onInc),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _money(line.lineTotal),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: scheme.primary,
                      ),
                ),
                TextButton(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: onRemove,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.delete_outline, size: 18, color: scheme.onSurfaceVariant),
                      const SizedBox(width: 6),
                      Text(
                        'REMOVE',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              letterSpacing: 1.4,
                              color: scheme.onSurfaceVariant,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _QtyBtn extends StatelessWidget {
  const _QtyBtn({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: SizedBox(
        width: 36,
        height: 36,
        child: Center(child: Icon(icon, size: 18, color: scheme.onSurface)),
      ),
    );
  }
}

class _CompleteTheLook extends StatelessWidget {
  const _CompleteTheLook();

  static const double _cardWidth = 168;

  /// Cross-axis height for the horizontal viewport. Must be finite — a vertical
  /// `ListView` gives children unbounded height, so shrink-wrapped horizontal
  /// `ListView`s assert ("Horizontal viewport was given unbounded height").
  static double _rowHeightForTextScale(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(1);
    return (248 * scale).clamp(248.0, 320.0);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final items = <({String title, double price, String imageUrl})>[
      (title: 'Pebbled Card Holder', price: 180, imageUrl: kCartCompleteLookCardHolderUrl),
      (title: 'Silk Pocket Square', price: 95, imageUrl: kCartCompleteLookPocketSquareUrl),
    ];

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SizedBox(
        height: _rowHeightForTextScale(context),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          physics: const ClampingScrollPhysics(),
          itemCount: items.length,
          separatorBuilder: (context, index) => const SizedBox(width: 12),
          itemBuilder: (context, index) {
            final it = items[index];
            return SizedBox(
              width: _cardWidth,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF1C1B1B).withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.12)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox(
                        height: 110,
                        width: _cardWidth - 20,
                        child: AtelierImage(
                          imageUrl: it.imageUrl,
                          fit: BoxFit.cover,
                          grayscale: true,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      it.title.toUpperCase(),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _money(it.price),
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _SummaryPanel extends StatelessWidget {
  const _SummaryPanel({
    required this.subtotal,
    required this.shipping,
    required this.tax,
    required this.total,
    required this.onCheckout,
  });

  final double subtotal;
  final double shipping;
  final double tax;
  final double total;
  final VoidCallback? onCheckout;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A).withValues(alpha: 0.42),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.12)),
      ),
      child: Column(
        children: [
          _SumRow(label: 'SUBTOTAL', value: _money(subtotal)),
          _SumRow(label: 'SHIPPING', value: shipping == 0 ? 'COMPLIMENTARY' : _money(shipping)),
          _SumRow(label: 'TAX (EST.)', value: _money(tax)),
          const SizedBox(height: 10),
          Divider(color: scheme.outlineVariant.withValues(alpha: 0.22)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  'TOTAL',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        letterSpacing: 4.0,
                        fontWeight: FontWeight.w800,
                        color: scheme.onSurface.withValues(alpha: 0.6),
                      ),
                ),
              ),
              Text(
                _money(total),
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: scheme.primary,
                      letterSpacing: -0.6,
                    ),
              ),
            ],
          ),
          if (onCheckout != null) ...[
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [Color(0xFFF2CA50), Color(0xFFD4AF37)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: scheme.primary.withValues(alpha: 0.18),
                      blurRadius: 28,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: onCheckout,
                    child: Center(
                      child: Text(
                        'PROCEED TO CHECKOUT',
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              letterSpacing: 2.6,
                              fontWeight: FontWeight.w900,
                              color: scheme.onPrimaryContainer,
                            ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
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
          color: active ? scheme.primary : const Color(0xFFD0C5AF),
          size: active ? 28 : 24,
        ),
      ),
    );
  }
}

class _SumRow extends StatelessWidget {
  const _SumRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    letterSpacing: 2.0,
                    color: scheme.onSurfaceVariant,
                  ),
            ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: scheme.onSurface,
                ),
          ),
        ],
      ),
    );
  }
}

String _money(double v) => '\$${v.toStringAsFixed(2)}';

