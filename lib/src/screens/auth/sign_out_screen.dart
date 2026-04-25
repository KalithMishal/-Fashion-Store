import 'package:flutter/material.dart';

import '../../data/sign_out_showcase.dart';
import '../../routing/app_router.dart';
import '../../widgets/atelier_image.dart';

class SignOutScreen extends StatelessWidget {
  const SignOutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Opacity(
            opacity: 0.30,
            child: AtelierImage(
              imageUrl: kSignOutObsidianBgUrl,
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
                    const Color(0xFF0E0E0E).withValues(alpha: 0.2),
                    const Color(0xFF0E0E0E).withValues(alpha: 0.8),
                    const Color(0xFF0E0E0E),
                  ],
                ),
              ),
            ),
          ),

          // Top overlay bar (matches HTML)
          SafeArea(
            bottom: false,
            child: SizedBox(
              height: 80,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        if (Navigator.of(context).canPop()) {
                          Navigator.of(context).pop();
                        }
                      },
                      icon: Icon(Icons.menu, color: scheme.onSurfaceVariant),
                      tooltip: 'Menu',
                    ),
                    const Spacer(),
                    Text(
                      'ATELIER',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            letterSpacing: 3.2,
                            color: scheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).pushNamedAndRemoveUntil(
                          AppRoutes.shell,
                          (_) => false,
                          arguments: const ShellArgs(initialIndex: 1),
                        );
                      },
                      icon: Icon(Icons.search, color: scheme.onSurfaceVariant),
                      tooltip: 'Search',
                    ),
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 56),
                  Text(
                    'LUXE',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          letterSpacing: 6.0,
                          fontWeight: FontWeight.w300,
                          color: scheme.onSurface.withValues(alpha: 0.9),
                        ),
                  ),
                  const Spacer(),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(28, 34, 28, 28),
                        decoration: BoxDecoration(
                          // Solid translucency (no blur) for Windows sharpness.
                          color: const Color(0xFF0E0E0E).withValues(alpha: 0.85),
                          border: Border.all(
                            color: scheme.outlineVariant.withValues(alpha: 0.10),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.80),
                              blurRadius: 80,
                              offset: const Offset(0, 28),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Icon(Icons.logout, size: 54, color: scheme.primary),
                            const SizedBox(height: 16),
                            Text(
                              'Are you sure you want to sign out?',
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                    fontWeight: FontWeight.w300,
                                    height: 1.15,
                                  ),
                            ),
                            const SizedBox(height: 14),
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 280),
                              child: Text(
                                'Your session will be ended and you will need to re-authenticate to access the gallery.',
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      height: 1.6,
                                      fontWeight: FontWeight.w300,
                                      color: scheme.onSurfaceVariant,
                                    ),
                              ),
                            ),
                            const SizedBox(height: 24),
                            SizedBox(
                              width: double.infinity,
                              height: 56,
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  side: BorderSide(color: scheme.primary, width: 0.75),
                                  foregroundColor: scheme.primary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onPressed: () {
                                  Navigator.of(context).pushNamedAndRemoveUntil(
                                    AppRoutes.login,
                                    (_) => false,
                                  );
                                },
                                child: const Text('Sign Out'),
                              ),
                            ),
                            const SizedBox(height: 14),
                            SizedBox(
                              width: double.infinity,
                              height: 56,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  gradient: LinearGradient(
                                    colors: [scheme.primary, scheme.primaryContainer],
                                  ),
                                ),
                                child: Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(12),
                                    onTap: () {
                                      Navigator.of(context).pushNamedAndRemoveUntil(
                                        AppRoutes.shell,
                                        (_) => false,
                                        arguments: const ShellArgs(initialIndex: 3),
                                      );
                                    },
                                    child: Center(
                                      child: Text(
                                        'Stay',
                                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                              color: scheme.onPrimary,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Column(
                    children: [
                      Container(
                        width: 1,
                        height: 56,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              scheme.primary.withValues(alpha: 0.5),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'CURATED SECURITY',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              letterSpacing: 3.0,
                              fontWeight: FontWeight.w600,
                              color: scheme.onSurfaceVariant.withValues(alpha: 0.4),
                            ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
