import 'package:flutter/material.dart';

import '../../data/checkout_showcase.dart';
import '../../routing/app_router.dart';
import '../../state/app_scope.dart';
import '../../widgets/atelier_image.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _payment = 0; // 0 = card, 1 = wallet

  Iterable<_OrderUiRow> _orderLinesForUi(dynamic cart) sync* {
    // Prefer actual cart content. If empty, use the refined prototype rows so
    // the screen still matches the Stitch HTML for review.
    try {
      final lines = (cart.lines as List).cast<dynamic>();
      if (lines.isNotEmpty) {
        for (final l in lines.take(3)) {
          final product = l.product;
          yield _OrderUiRow(
            title: (product.name as String).toUpperCase(),
            subtitle: '${product.category} / Qty ${l.quantity}',
            price: '\$${(l.lineTotal as double).toStringAsFixed(2)}',
            imageUrl: (product.imageUrl as String?) ?? kCheckoutMantleCoatUrl,
          );
        }
        return;
      }
    } catch (_) {
      // If cart shape changes, fall back to static UI rows.
    }

    yield const _OrderUiRow(
      title: 'ATELIER MANTLE COAT',
      subtitle: 'Midnight Black / Size XL',
      price: '\$1,250.00',
      imageUrl: kCheckoutMantleCoatUrl,
    );
    yield const _OrderUiRow(
      title: 'ARCHIVE LEATHER BOOTS',
      subtitle: 'Matte Onyx / Size 44',
      price: '\$890.00',
      imageUrl: kCheckoutLeatherBootsUrl,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = AppScope.of(context).cart;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      body: AnimatedBuilder(
        animation: cart,
        builder: (context, _) {
          final subtotal = cart.subtotal;
          final total = subtotal; // Shipping complimentary in refined design.

          return Stack(
            children: [
              const Positioned.fill(
                child: ColoredBox(color: Color(0xFF0E0E0E)),
              ),

              // Fixed top navigation (matches HTML).
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                child: _TopNav(
                  onBack: () => Navigator.of(context).pop(),
                  onClose: () => Navigator.of(context).pop(),
                ),
              ),

              // Main content.
              ListView(
                padding: const EdgeInsets.fromLTRB(24, 112, 24, 160),
                children: [
                  const SizedBox(height: 4),
                  const _Stepper(),
                  const SizedBox(height: 26),
                  Text(
                    'Checkout',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          fontSize: 36,
                          fontWeight: FontWeight.w300,
                          letterSpacing: -0.4,
                        ),
                  ),
                  const SizedBox(height: 26),

                  // 01 Delivery Address
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '01 DELIVERY ADDRESS',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              letterSpacing: 3.2,
                              color: scheme.onSurfaceVariant,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                      TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                        ),
                        child: Text(
                          'CHANGE',
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: scheme.primary,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.0,
                              ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFF201F1F),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.10)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Alexander Sterling',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: scheme.onSurface,
                              ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '722 Fifth Avenue, 14th Floor\nManhattan, New York 10019\nUnited States',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                height: 1.55,
                                color: scheme.onSurfaceVariant,
                              ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Icon(
                              Icons.local_shipping,
                              size: 16,
                              color: scheme.onSurfaceVariant.withValues(alpha: 0.60),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Standard Delivery (3–5 business days)',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: scheme.onSurfaceVariant.withValues(alpha: 0.60),
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // 02 Payment Method
                  Text(
                    '02 PAYMENT METHOD',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          letterSpacing: 3.2,
                          color: scheme.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  const SizedBox(height: 16),
                  _PaymentCard(
                    selected: _payment == 0,
                    onTap: () => setState(() => _payment = 0),
                    leading: const _MiniBrand(label: 'VISA'),
                    title: '•••• •••• •••• 8842',
                    subtitle: 'Expires 12/26',
                  ),
                  const SizedBox(height: 12),
                  _PaymentCard(
                    selected: _payment == 1,
                    onTap: () => setState(() => _payment = 1),
                    leading: const _MiniBrand(icon: Icons.account_balance_wallet_outlined),
                    title: 'Apple Pay',
                    subtitle: 'Fast & Secure',
                  ),

                  const SizedBox(height: 30),

                  // 03 Order Review
                  Text(
                    '03 ORDER REVIEW',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          letterSpacing: 3.2,
                          color: scheme.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  const SizedBox(height: 16),
                  ..._orderLinesForUi(cart).map(
                    (row) => Padding(
                      padding: const EdgeInsets.only(bottom: 18),
                      child: _OrderRow(
                        title: row.title,
                        subtitle: row.subtitle,
                        price: row.price,
                        imageUrl: row.imageUrl,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),
                  Divider(color: scheme.outlineVariant.withValues(alpha: 0.10)),
                  const SizedBox(height: 16),
                  _Sum(label: 'Subtotal', value: '\$${subtotal.toStringAsFixed(2)}'),
                  _Sum(
                    label: 'Shipping',
                    value: 'COMPLIMENTARY',
                    valueColor: scheme.primary,
                    smallCaps: true,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'TOTAL',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                letterSpacing: 4.0,
                                fontWeight: FontWeight.w300,
                                color: scheme.onSurface,
                              ),
                        ),
                      ),
                      Text(
                        '\$${total.toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                              color: scheme.primary,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(24, 14, 24, 18),
                  decoration: BoxDecoration(
                    // Solid translucency (no blur) to keep Windows sharp.
                    color: const Color(0xFF0E0E0E).withValues(alpha: 0.88),
                    border: Border(
                      top: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.12)),
                    ),
                  ),
                  child: SafeArea(
                    top: false,
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 520),
                        child: _PlaceOrderButton(
                          onPressed: () async {
                            if (cart.lines.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Your cart is empty.')),
                              );
                              return;
                            }
                            await showDialog<void>(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('Order placed'),
                                content: const Text(
                                  'Phase 1 UI: order is not saved yet.\n\nIn Phase 2 we will save orders to Firestore.',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.of(context).pop(),
                                    child: const Text('OK'),
                                  ),
                                ],
                              ),
                            );
                            cart.clear();
                            if (!context.mounted) return;
                            Navigator.of(context).pushNamedAndRemoveUntil(
                              AppRoutes.shell,
                              (_) => false,
                              arguments: const ShellArgs(initialIndex: 3),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _TopNav extends StatelessWidget {
  const _TopNav({required this.onBack, required this.onClose});
  final VoidCallback onBack;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SafeArea(
      bottom: false,
      child: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        color: const Color(0xFF131313),
        child: Row(
          children: [
            IconButton(
              onPressed: onBack,
              icon: Icon(Icons.arrow_back, color: scheme.primary),
              tooltip: 'Back',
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
              onPressed: onClose,
              icon: Icon(Icons.close, color: scheme.primary),
              tooltip: 'Close',
            ),
          ],
        ),
      ),
    );
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    Widget step(int n, String label) {
      return Column(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: scheme.primary,
              shape: BoxShape.circle,
              border: const Border.fromBorderSide(BorderSide(color: Color(0xFF0E0E0E), width: 4)),
            ),
            child: Center(
              child: Text(
                '$n',
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label.toUpperCase(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontSize: 10,
                  letterSpacing: 2.2,
                  color: scheme.primary,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      );
    }

    return Stack(
      children: [
        Positioned.fill(
          child: Align(
            alignment: Alignment.center,
            child: Container(height: 1, color: const Color(0xFF2A2A2A)),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: SizedBox(height: 72),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              step(1, 'Shipping'),
              step(2, 'Payment'),
              step(3, 'Review'),
            ],
          ),
        ),
      ],
    );
  }
}

class _PaymentCard extends StatelessWidget {
  const _PaymentCard({
    required this.selected,
    required this.onTap,
    required this.leading,
    required this.title,
    required this.subtitle,
  });

  final bool selected;
  final VoidCallback onTap;
  final Widget leading;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF2A2A2A) : const Color(0xFF131313),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            width: selected ? 2 : 1,
            color: selected ? scheme.primary.withValues(alpha: 0.6) : scheme.outlineVariant.withValues(alpha: 0.12),
          ),
        ),
        child: Row(
          children: [
            leading,
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 12)),
                ],
              ),
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  width: 2,
                  color: selected ? scheme.primary : scheme.outlineVariant.withValues(alpha: 0.4),
                ),
              ),
              child: selected
                  ? Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(color: scheme.primary, shape: BoxShape.circle),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniBrand extends StatelessWidget {
  const _MiniBrand({this.label, this.icon});
  final String? label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: 48,
      height: 32,
      decoration: BoxDecoration(
        color: const Color(0xFF353534),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.18)),
      ),
      child: Center(
        child: label != null
            ? Text(
                label!,
                style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800, fontStyle: FontStyle.italic),
              )
            : Icon(icon, size: 18, color: scheme.onSurfaceVariant),
      ),
    );
  }
}

class _OrderRow extends StatelessWidget {
  const _OrderRow({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.imageUrl,
  });

  final String title;
  final String subtitle;
  final String price;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: SizedBox(
            width: 80,
            height: 96,
            child: AtelierImage(
              imageUrl: imageUrl,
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
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
              ),
              const SizedBox(height: 6),
              Text(subtitle, style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 12)),
              const SizedBox(height: 10),
              Text(price, style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w700, fontSize: 14)),
            ],
          ),
        ),
      ],
    );
  }
}

class _Sum extends StatelessWidget {
  const _Sum({required this.label, required this.value, this.valueColor, this.smallCaps = false});
  final String label;
  final String value;
  final Color? valueColor;
  final bool smallCaps;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(label, style: TextStyle(color: scheme.onSurfaceVariant))),
          Text(
            value,
            style: TextStyle(
              color: valueColor ?? scheme.onSurfaceVariant,
              fontWeight: FontWeight.w700,
              letterSpacing: smallCaps ? 2.2 : 0,
              fontSize: smallCaps ? 10 : 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _PlaceOrderButton extends StatelessWidget {
  const _PlaceOrderButton({required this.onPressed});
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        gradient: LinearGradient(colors: [scheme.primary, scheme.primaryContainer]),
        boxShadow: [
          BoxShadow(
            color: scheme.primary.withValues(alpha: 0.14),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 18),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock, size: 18, color: scheme.onPrimary),
                const SizedBox(width: 10),
                Text(
                  'PLACE ORDER',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        letterSpacing: 2.6,
                        fontWeight: FontWeight.w900,
                        color: scheme.onPrimary,
                      ),
                ),
                const SizedBox(width: 10),
                Icon(Icons.arrow_forward, color: scheme.onPrimary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OrderUiRow {
  const _OrderUiRow({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.imageUrl,
  });

  final String title;
  final String subtitle;
  final String price;
  final String imageUrl;
}

