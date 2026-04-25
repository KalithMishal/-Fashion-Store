import 'package:flutter/material.dart';

import '../data/home_showcase.dart';
import '../routing/app_router.dart';

/// Slide-out navigation for ATELIER shell screens (no [BackdropFilter]; solid panel).
///
/// Call [showAtelierSideMenu] from the hamburger on Home / Search / Wishlist / Profile.
abstract final class AtelierSideMenu {
  static const double _width = 300;

  static Future<void> show(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final parentNav = Navigator.of(context);

    return showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.black.withValues(alpha: 0.55),
      transitionDuration: const Duration(milliseconds: 260),
      pageBuilder: (dialogContext, animation, secondaryAnimation) {
        return Align(
          alignment: Alignment.centerLeft,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(-1, 0),
              end: Offset.zero,
            ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
            child: Material(
              color: const Color(0xFF1C1B1B),
              elevation: 16,
              shadowColor: Colors.black54,
              child: SizedBox(
                width: _width,
                height: MediaQuery.sizeOf(dialogContext).height,
                child: SafeArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 12, 8, 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'ATELIER',
                                style: Theme.of(dialogContext).textTheme.titleMedium?.copyWith(
                                      letterSpacing: 6,
                                      fontWeight: FontWeight.w300,
                                      color: scheme.onSurface,
                                    ),
                              ),
                            ),
                            IconButton(
                              onPressed: () => Navigator.of(dialogContext).pop(),
                              icon: Icon(Icons.close, color: scheme.onSurfaceVariant),
                              tooltip: 'Close',
                            ),
                          ],
                        ),
                      ),
                      Divider(height: 1, color: scheme.outlineVariant.withValues(alpha: 0.12)),
                      Expanded(
                        child: ListView(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          children: [
                            _section(dialogContext, 'BROWSE'),
                            _tile(
                              dialogContext,
                              parentNav,
                              Icons.home_outlined,
                              'Home',
                              () => _goShell(parentNav, dialogContext, 0),
                            ),
                            _tile(
                              dialogContext,
                              parentNav,
                              Icons.search,
                              'Search & Discover',
                              () => _goShell(parentNav, dialogContext, 1),
                            ),
                            _tile(
                              dialogContext,
                              parentNav,
                              Icons.favorite_border,
                              'Wishlist',
                              () => _goShell(parentNav, dialogContext, 2),
                            ),
                            _tile(
                              dialogContext,
                              parentNav,
                              Icons.person_outline,
                              'Profile',
                              () => _goShell(parentNav, dialogContext, 3),
                            ),
                            _section(dialogContext, 'SHOP'),
                            _tile(
                              dialogContext,
                              parentNav,
                              Icons.grid_view,
                              'All products',
                              () => _pushAfterPop(
                                parentNav,
                                dialogContext,
                                () => parentNav.pushNamed(
                                  AppRoutes.productList,
                                  arguments: const ProductListArgs(category: 'All'),
                                ),
                              ),
                            ),
                            _section(dialogContext, 'EXCLUSIVE'),
                            _tile(
                              dialogContext,
                              parentNav,
                              Icons.lock_outline,
                              'The Vault',
                              () => _pushAfterPop(
                                parentNav,
                                dialogContext,
                                () => parentNav.pushNamed(AppRoutes.vault),
                              ),
                            ),
                            _tile(
                              dialogContext,
                              parentNav,
                              Icons.support_agent,
                              'Concierge & Styling',
                              () => _pushAfterPop(
                                parentNav,
                                dialogContext,
                                () => parentNav.pushNamed(AppRoutes.concierge),
                              ),
                            ),
                            _tile(
                              dialogContext,
                              parentNav,
                              Icons.workspace_premium_outlined,
                              'Membership',
                              () => _pushAfterPop(
                                parentNav,
                                dialogContext,
                                () => parentNav.pushNamed(AppRoutes.membership),
                              ),
                            ),
                            _section(dialogContext, 'BAG'),
                            _tile(
                              dialogContext,
                              parentNav,
                              Icons.shopping_bag_outlined,
                              'Cart',
                              () => _pushAfterPop(
                                parentNav,
                                dialogContext,
                                () => parentNav.pushNamed(AppRoutes.cart),
                              ),
                            ),
                            _section(dialogContext, 'TRY ON'),
                            _tile(
                              dialogContext,
                              parentNav,
                              Icons.view_in_ar,
                              'AR Fitting Room (sample)',
                              () => _pushAfterPop(
                                parentNav,
                                dialogContext,
                                () => parentNav.pushNamed(
                                  AppRoutes.arFittingRoom,
                                  arguments: ArFittingRoomArgs(product: kHomeArrivalShowcase.first),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(height: 1, color: scheme.outlineVariant.withValues(alpha: 0.12)),
                      _tile(
                        dialogContext,
                        parentNav,
                        Icons.login,
                        'Sign in',
                        () => _pushAfterPop(
                          parentNav,
                          dialogContext,
                          () => parentNav.pushNamedAndRemoveUntil(
                            AppRoutes.login,
                            (_) => false,
                          ),
                        ),
                        dense: true,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) => child,
    );
  }

  static Widget _section(BuildContext context, String title) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 6),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              letterSpacing: 2.4,
              fontWeight: FontWeight.w800,
              color: scheme.primary.withValues(alpha: 0.85),
              fontSize: 10,
            ),
      ),
    );
  }

  static Widget _tile(
    BuildContext dialogContext,
    NavigatorState parentNav,
    IconData icon,
    String label,
    void Function() afterClose, {
    bool dense = false,
  }) {
    final scheme = Theme.of(dialogContext).colorScheme;
    return ListTile(
      dense: dense,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
      leading: Icon(icon, color: scheme.primary, size: 22),
      title: Text(
        label,
        style: TextStyle(
          color: scheme.onSurface,
          fontWeight: FontWeight.w500,
          fontSize: dense ? 13 : 15,
        ),
      ),
      onTap: () => afterClose(),
    );
  }

  static void _goShell(NavigatorState parentNav, BuildContext dialogContext, int index) {
    Navigator.of(dialogContext).pop();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      parentNav.pushNamedAndRemoveUntil(
        AppRoutes.shell,
        (_) => false,
        arguments: ShellArgs(initialIndex: index),
      );
    });
  }

  static void _pushAfterPop(
    NavigatorState parentNav,
    BuildContext dialogContext,
    void Function() push,
  ) {
    Navigator.of(dialogContext).pop();
    WidgetsBinding.instance.addPostFrameCallback((_) => push());
  }
}
