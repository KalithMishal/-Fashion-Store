import 'package:flutter/material.dart';

import '../../data/membership_showcase.dart';
import '../../routing/app_router.dart';

class MembershipScreen extends StatelessWidget {
  const MembershipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                backgroundColor: scheme.surface,
                elevation: 0,
                leading: IconButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: Icon(Icons.menu, color: scheme.primary),
                ),
                title: Text(
                  'ATELIER',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        letterSpacing: 7,
                        fontWeight: FontWeight.w300,
                      ),
                ),
                actions: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pushNamed(AppRoutes.cart),
                    icon: Icon(Icons.shopping_bag_outlined, color: scheme.primary),
                  ),
                ],
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 22, 24, 16),
                  child: _HeroTierCard(scheme: scheme),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
                  child: _ProgressAndPoints(scheme: scheme),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
                  child: _Privileges(scheme: scheme),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 140),
                  child: _RecentActivity(scheme: scheme),
                ),
              ),
            ],
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 10,
            child: SafeArea(
              top: false,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Material(
                      color: const Color(0xFF353534).withValues(alpha: 0.80),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.20)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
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
                              icon: Icons.lock_outline,
                              active: false,
                              onTap: () => Navigator.of(context).pushNamed(AppRoutes.vault),
                            ),
                            _DockIcon(
                              icon: Icons.support_agent_outlined,
                              active: false,
                              onTap: () => Navigator.of(context).pushNamed(AppRoutes.concierge),
                            ),
                            _DockIcon(
                              icon: Icons.view_in_ar,
                              active: false,
                              onTap: () => Navigator.of(context).pushNamed(AppRoutes.arFittingRoom),
                            ),
                            _DockIcon(icon: Icons.workspace_premium, active: true, onTap: () {}),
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
      ),
    );
  }
}

class _HeroTierCard extends StatelessWidget {
  const _HeroTierCard({required this.scheme});
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: scheme.surface),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 900;

                final left = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CURRENT STATUS',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            letterSpacing: 3.0,
                            fontWeight: FontWeight.w600,
                            color: scheme.onSurfaceVariant,
                          ),
                    ),
                    const SizedBox(height: 8),
                    ShaderMask(
                      shaderCallback: (rect) => LinearGradient(
                        colors: [scheme.primary, scheme.primaryContainer],
                      ).createShader(rect),
                      child: Text(
                        'Obsidian Tier',
                        style: Theme.of(context).textTheme.displaySmall?.copyWith(
                              fontWeight: FontWeight.w300,
                              letterSpacing: -0.8,
                              color: Colors.white,
                            ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'You are among our most distinguished collectors. Your journey towards the zenith of luxury continues.',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            height: 1.6,
                            fontWeight: FontWeight.w300,
                            color: scheme.onSurfaceVariant,
                          ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Container(height: 1, width: 48, color: scheme.primary),
                        const SizedBox(width: 10),
                        Text(
                          'MEMBER SINCE 2021',
                          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                letterSpacing: 2.0,
                                fontWeight: FontWeight.w600,
                                color: scheme.primary,
                              ),
                        ),
                      ],
                    ),
                  ],
                );

                final badge = AspectRatio(
                  aspectRatio: 1,
                  child: Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 220,
                          height: 220,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.2)),
                          ),
                        ),
                        Container(
                          width: 180,
                          height: 180,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: scheme.primary.withValues(alpha: 0.12)),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.workspace_premium_outlined,
                              size: 64,
                              color: scheme.primary,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'V-0892',
                              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                    fontWeight: FontWeight.w300,
                                    letterSpacing: 4.0,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );

                return wide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(child: left),
                          const SizedBox(width: 18),
                          SizedBox(width: 320, child: badge),
                        ],
                      )
                    : Column(
                        children: [
                          left,
                          const SizedBox(height: 18),
                          SizedBox(height: 240, child: badge),
                        ],
                      );
              },
            ),
          ),
          Positioned(
            right: -80,
            top: -80,
            child: Container(
              width: 320,
              height: 320,
              decoration: BoxDecoration(
                color: scheme.primary.withValues(alpha: 0.06),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: -70,
            bottom: -70,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                color: scheme.primary.withValues(alpha: 0.06),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressAndPoints extends StatelessWidget {
  const _ProgressAndPoints({required this.scheme});
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 900;

        final progress = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'PATH TO EXCELLENCE',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              letterSpacing: 2.6,
                              fontWeight: FontWeight.w600,
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text.rich(
                        TextSpan(
                          text: 'Next Milestone: ',
                          children: [
                            TextSpan(
                              text: 'Onyx',
                              style: TextStyle(
                                color: scheme.onSurface,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w300,
                            ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '75%',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w300,
                            color: scheme.primary,
                          ),
                    ),
                    Text(
                      'COMPLETE',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            letterSpacing: 1.2,
                          ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: SizedBox(
                height: 8,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(color: scheme.surfaceContainerHighest.withValues(alpha: 0.35)),
                    FractionallySizedBox(
                      widthFactor: 0.75,
                      alignment: Alignment.centerLeft,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [scheme.primaryContainer, scheme.primary],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Acquire 2,500 more credits to unlock the Onyx archive.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w300,
                    color: scheme.onSurfaceVariant,
                  ),
            ),
          ],
        );

        final points = Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF1C1B1B).withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.14)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.auto_awesome, color: scheme.primary),
                  const SizedBox(width: 10),
                  Text(
                    'POINTS BALANCE',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          letterSpacing: 2.6,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text.rich(
                TextSpan(
                  text: '18,450 ',
                  children: [
                    TextSpan(
                      text: 'AP',
                      style: TextStyle(
                        fontSize: 14,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.w300,
                      letterSpacing: -0.6,
                    ),
              ),
            ],
          ),
        );

        if (!wide) {
          return Column(
            children: [
              progress,
              const SizedBox(height: 14),
              points,
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(flex: 2, child: progress),
            const SizedBox(width: 18),
            Expanded(child: points),
          ],
        );
      },
    );
  }
}

class _Privileges extends StatelessWidget {
  const _Privileges({required this.scheme});
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Tier Privileges',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w300,
                    ),
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'VIEW ALL',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      letterSpacing: 2.2,
                      fontWeight: FontWeight.w800,
                      color: scheme.primary,
                    ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 900;
            if (!wide) {
              return Column(
                children: const [
                  _PrivilegeLargeCard(),
                  SizedBox(height: 12),
                  _PrivilegeConciergeCard(),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: _PrivilegeSmallCard(icon: Icons.local_shipping, title: 'Global Shipping', subtitle: 'Complimentary white-glove delivery on all acquisitions worldwide.')),
                      SizedBox(width: 12),
                      Expanded(child: _PrivilegeSmallCard(icon: Icons.stars, title: 'Private Events', subtitle: 'VIP invitations to gallery openings and artisan workshops.')),
                    ],
                  ),
                ],
              );
            }

            return const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 2, child: _PrivilegeLargeCard()),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    children: [
                      _PrivilegeConciergeCard(),
                      SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(child: _PrivilegeSmallCard(icon: Icons.local_shipping, title: 'Global Shipping', subtitle: 'Complimentary white-glove delivery on all acquisitions worldwide.')),
                          SizedBox(width: 12),
                          Expanded(child: _PrivilegeSmallCard(icon: Icons.stars, title: 'Private Events', subtitle: 'VIP invitations to gallery openings and artisan workshops.')),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _PrivilegeLargeCard extends StatelessWidget {
  const _PrivilegeLargeCard();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 380,
        decoration: BoxDecoration(
          color: scheme.surface,
          border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.12)),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Opacity(
              opacity: 0.40,
              child: Image.network(kMembershipPrivilegeVaultBgUrl, fit: BoxFit.cover),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    const Color(0xFF0E0E0E).withValues(alpha: 0.9),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: scheme.primary,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      'ACTIVE',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            letterSpacing: 2.2,
                            fontWeight: FontWeight.w900,
                            color: Colors.black,
                          ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Early Access to The Vault',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w300,
                        ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Preview and reserve limited-edition releases 48 hours before the global unveiling.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          height: 1.6,
                          fontWeight: FontWeight.w300,
                          color: scheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PrivilegeConciergeCard extends StatelessWidget {
  const _PrivilegeConciergeCard();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1B1B).withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.support_agent, size: 40, color: scheme.primary),
              const Spacer(),
              Icon(Icons.north_east, color: scheme.onSurfaceVariant.withValues(alpha: 0.3)),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            'Private Concierge',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w300),
          ),
          const SizedBox(height: 8),
          Text(
            'Dedicated lifestyle manager available 24/7 for bespoke requests.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  height: 1.6,
                  fontWeight: FontWeight.w300,
                  color: scheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }
}

class _PrivilegeSmallCard extends StatelessWidget {
  const _PrivilegeSmallCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: scheme.primary),
          const SizedBox(height: 10),
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  height: 1.6,
                  color: scheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }
}

class _RecentActivity extends StatelessWidget {
  const _RecentActivity({required this.scheme});
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    Widget row({
      required String date,
      required String title,
      required String subtitle,
      required Widget trailing,
      bool alt = false,
    }) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: alt ? const Color(0xFF1C1B1B) : scheme.surface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 56,
              child: Text(
                date,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(
                    subtitle.toUpperCase(),
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          letterSpacing: 2.0,
                          color: scheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
            trailing,
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Status Activity',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w300),
        ),
        const SizedBox(height: 12),
        row(
          date: 'OCT 24',
          title: 'Vault Reservation',
          subtitle: 'Obsidian Relic #092',
          trailing: Text('+1,200 XP', style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w600)),
          alt: false,
        ),
        const SizedBox(height: 8),
        row(
          date: 'OCT 12',
          title: 'Gallery Visit',
          subtitle: 'London Flagship',
          trailing: Text('+250 XP', style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w600)),
          alt: true,
        ),
        const SizedBox(height: 8),
        row(
          date: 'SEP 29',
          title: 'Tier Renewal',
          subtitle: 'Obsidian Status Confirmed',
          trailing: Icon(Icons.verified, color: scheme.primary),
          alt: false,
        ),
      ],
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
          color: active ? scheme.primary : const Color(0xFFAAAAAA),
          size: active ? 28 : 26,
        ),
      ),
    );
  }
}

