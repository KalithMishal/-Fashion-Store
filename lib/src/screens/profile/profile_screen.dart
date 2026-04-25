import 'package:flutter/material.dart';

import '../../data/profile_showcase.dart';
import '../../routing/app_router.dart';
import '../../widgets/atelier_image.dart';
import '../../widgets/atelier_side_menu.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: Stack(
        children: [
          const Positioned.fill(child: ColoredBox(color: Color(0xFF0A0A0A))),
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: _TopAppBar(scheme: scheme),
          ),
          ListView(
            padding: const EdgeInsets.fromLTRB(24, 112, 24, 140),
            children: [
              const SizedBox(height: 4),
              const _HeroProfile(),
              const SizedBox(height: 20),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: Column(
                  children: [
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      childAspectRatio: 1,
                      children: const [
                        _SquareCard(
                          icon: Icons.history,
                          title: 'Order History',
                          subtitle: '12 recent deliveries',
                        ),
                        _SquareCard(
                          icon: Icons.payments_outlined,
                          title: 'Payment Methods',
                          subtitle: 'Visa ending in •••• 9012',
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const _WideCard(
                      icon: Icons.location_on,
                      title: 'Shipping Addresses',
                      subtitle: '2 active locations saved',
                    ),
                    const SizedBox(height: 20),
                    const _WideCard(
                      icon: Icons.settings,
                      title: 'Settings',
                      subtitle: 'Preferences, Privacy, & Notifications',
                      rotateIcon: true,
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.white.withValues(alpha: 0.10)),
                          foregroundColor: scheme.onSurfaceVariant,
                          backgroundColor: Colors.transparent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        onPressed: () => Navigator.of(context).pushNamed(AppRoutes.signOut),
                        icon: const Icon(Icons.logout, size: 18),
                        label: Text(
                          'SIGN OUT',
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                letterSpacing: 2.6,
                                fontWeight: FontWeight.w600,
                                fontSize: 10,
                              ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TopAppBar extends StatelessWidget {
  const _TopAppBar({required this.scheme});
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        color: const Color(0xFF131313),
        child: Row(
          children: [
            IconButton(
              onPressed: () => AtelierSideMenu.show(context),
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
    );
  }
}

class _HeroProfile extends StatelessWidget {
  const _HeroProfile();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 132,
              height: 132,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: scheme.primary.withValues(alpha: 0.30), width: 0.75),
              ),
              child: ClipOval(
                child: AtelierImage(
                  imageUrl: kProfileAvatarUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              right: 2,
              bottom: 2,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: scheme.primary,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Icon(Icons.edit, size: 18, color: scheme.onPrimary),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Text(
          'Julian Thorne',
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontSize: 40,
                fontWeight: FontWeight.w300,
                letterSpacing: -0.6,
              ),
        ),
        const SizedBox(height: 6),
        Text(
          'ELITE MEMBER SINCE 2021',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                letterSpacing: 3.0,
                fontWeight: FontWeight.w300,
                color: const Color(0xFFD4AF37),
                fontSize: 10,
              ),
        ),
      ],
    );
  }
}

class _SquareCard extends StatelessWidget {
  const _SquareCard({required this.icon, required this.title, required this.subtitle});
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: const Color(0xFF2A2A2A),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 36, color: scheme.primary),
              const Spacer(),
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w300,
                      fontSize: 12,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WideCard extends StatelessWidget {
  const _WideCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.rotateIcon = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool rotateIcon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: const Color(0xFF2A2A2A),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF201F1F),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Transform.rotate(
                  angle: rotateIcon ? 0.25 : 0,
                  child: Icon(icon, color: scheme.primary),
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            fontWeight: FontWeight.w300,
                            fontSize: 12,
                          ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: scheme.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}

