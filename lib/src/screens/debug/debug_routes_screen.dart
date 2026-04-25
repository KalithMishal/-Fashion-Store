import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../data/home_showcase.dart';
import '../../models/product.dart';
import '../../routing/app_router.dart';
import '../../state/app_scope.dart';

/// Lists all major ATELIER screens for manual QA. Only intended for [kDebugMode].
class DebugRoutesScreen extends StatelessWidget {
  const DebugRoutesScreen({super.key});

  static Product get _sampleProduct => kHomeArrivalShowcase.first;

  @override
  Widget build(BuildContext context) {
    if (!kDebugMode) {
      return const Scaffold(
        body: Center(child: Text('Screen index is only available in debug builds.')),
      );
    }
    final scheme = Theme.of(context).colorScheme;

    final entries = <_Entry>[
      _Entry('01 · Login', 'Auth entry', () {
        Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.login, (_) => false);
      }),
      _Entry('02 · The Atelier Story', 'Brand narrative', () {
        Navigator.of(context).pushNamed(AppRoutes.story);
      }),
      _Entry('03 · Home (shell)', 'Tab 0', () {
        Navigator.of(context).pushNamed(
          AppRoutes.shell,
          arguments: const ShellArgs(initialIndex: 0),
        );
      }),
      _Entry('04 · Search & Discover', 'Tab 1', () {
        Navigator.of(context).pushNamed(
          AppRoutes.shell,
          arguments: const ShellArgs(initialIndex: 1),
        );
      }),
      _Entry('05 · Wishlist', 'Tab 2', () {
        Navigator.of(context).pushNamed(
          AppRoutes.shell,
          arguments: const ShellArgs(initialIndex: 2),
        );
      }),
      _Entry('06 · Profile', 'Tab 3', () {
        Navigator.of(context).pushNamed(
          AppRoutes.shell,
          arguments: const ShellArgs(initialIndex: 3),
        );
      }),
      _Entry('07 · Product list', 'Category: All', () {
        Navigator.of(context).pushNamed(
          AppRoutes.productList,
          arguments: const ProductListArgs(category: 'All'),
        );
      }),
      _Entry('08 · Product detail', 'Sample product from Home showcase', () {
        Navigator.of(context).pushNamed(
          AppRoutes.productDetails,
          arguments: ProductDetailsArgs(product: _sampleProduct),
        );
      }),
      _Entry('09 · AR Fitting Room', 'Same sample product', () {
        Navigator.of(context).pushNamed(
          AppRoutes.arFittingRoom,
          arguments: ArFittingRoomArgs(product: _sampleProduct),
        );
      }),
      _Entry('10 · Vault', '', () {
        Navigator.of(context).pushNamed(AppRoutes.vault);
      }),
      _Entry('11 · Concierge', '', () {
        Navigator.of(context).pushNamed(AppRoutes.concierge);
      }),
      _Entry('12 · Membership', '', () {
        Navigator.of(context).pushNamed(AppRoutes.membership);
      }),
      _Entry('13 · Cart', 'Opens cart (may be empty)', () {
        Navigator.of(context).pushNamed(AppRoutes.cart);
      }),
      _Entry('14 · Checkout', 'Adds sample line then opens checkout', () {
        final cart = AppScope.of(context).cart;
        cart.clear();
        cart.add(_sampleProduct, quantity: 1);
        Navigator.of(context).pushNamed(AppRoutes.checkout);
      }),
      _Entry('15 · Sign out', 'Confirmation UI', () {
        Navigator.of(context).pushNamed(AppRoutes.signOut);
      }),
      _Entry('16 · Create account', 'Register', () {
        Navigator.of(context).pushNamed(AppRoutes.register);
      }),
      _Entry('17 · Forgot password', '', () {
        Navigator.of(context).pushNamed(AppRoutes.forgotPassword);
      }),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF131313),
        title: const Text('Screen index (debug)'),
        foregroundColor: scheme.onSurface,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: entries.length,
        separatorBuilder: (context, index) => const SizedBox(height: 8),
        itemBuilder: (context, i) {
          final e = entries[i];
          return Material(
            color: const Color(0xFF1C1B1B),
            borderRadius: BorderRadius.circular(12),
            child: ListTile(
              title: Text(e.title, style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: e.subtitle.isEmpty ? null : Text(e.subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: e.onTap,
            ),
          );
        },
      ),
    );
  }
}

class _Entry {
  const _Entry(this.title, this.subtitle, this.onTap);
  final String title;
  final String subtitle;
  final void Function() onTap;
}
