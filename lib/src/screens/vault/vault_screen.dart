import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/vault_showcase.dart';
import '../../routing/app_router.dart';
import '../../widgets/atelier_image.dart';

const Color _kDockMuted = Color(0xFFAAAAAA);
const Color _kPageBg = Color(0xFF0E0E0E);
const Color _kTrunkSurface = Color(0xFF2A2A2A);

class VaultScreen extends StatelessWidget {
  const VaultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: _kPageBg,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                toolbarHeight: 64,
                backgroundColor: scheme.surface,
                elevation: 0,
                surfaceTintColor: Colors.transparent,
                bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(1),
                  child: Divider(
                    height: 1,
                    thickness: 1,
                    color: scheme.outlineVariant.withValues(alpha: 0.10),
                  ),
                ),
                leading: IconButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: Icon(Icons.menu, color: scheme.primary),
                ),
                centerTitle: true,
                title: Text(
                  'ATELIER',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w300,
                        letterSpacing: 8.0,
                        color: scheme.onSurface,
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
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.lock, size: 16, color: scheme.primary),
                          const SizedBox(width: 8),
                          Text(
                            'HIGH SECURITY ACCESS GRANTED',
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                  fontSize: 10,
                                  letterSpacing: 2.0,
                                  fontWeight: FontWeight.w700,
                                  color: scheme.primary,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'The Vault',
                        style: Theme.of(context).textTheme.displaySmall?.copyWith(
                              fontSize: 56,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -1.5,
                              height: 1.0,
                            ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Reserved for Black Tier members. These items are strictly one-of-one, crafted upon successful allocation.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 18,
                              height: 1.65,
                              fontWeight: FontWeight.w300,
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
                sliver: SliverToBoxAdapter(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final wide = constraints.maxWidth >= 900;
                      if (!wide) {
                        return const Column(
                          children: [
                            _VaultWatchCard(imageUrl: kVaultDiamondWatchUrl),
                            SizedBox(height: 32),
                            _VaultTrunkCard(imageUrl: kVaultSovereignTrunkUrl),
                            SizedBox(height: 32),
                            _GenesisKeyCard(),
                          ],
                        );
                      }

                      return Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Expanded(flex: 8, child: _VaultWatchCard(imageUrl: kVaultDiamondWatchUrl)),
                              SizedBox(width: 32),
                              Expanded(flex: 4, child: _VaultTrunkCard(imageUrl: kVaultSovereignTrunkUrl)),
                            ],
                          ),
                          const SizedBox(height: 32),
                          const _GenesisKeyCard(),
                        ],
                      );
                    },
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 48, 24, 140),
                  child: Column(
                    children: [
                      Divider(color: scheme.outlineVariant.withValues(alpha: 0.10)),
                      const SizedBox(height: 48),
                      Icon(Icons.shield_outlined, size: 36, color: scheme.outline),
                      const SizedBox(height: 16),
                      Text(
                        'PROTECTED ENVIRONMENT',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontSize: 12,
                              letterSpacing: 3.6,
                              fontWeight: FontWeight.w700,
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Session: 92-XKB-882 | Encryption: 4096-bit AES | User: Alexander Voss',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.robotoMono(
                          fontSize: 10,
                          height: 1.9,
                          color: const Color(0xFF333333),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 8,
            child: SafeArea(
              top: false,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Material(
                      color: const Color(0xEB131313),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.20)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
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
                            _DockIcon(icon: Icons.lock, active: true, onTap: () {}),
                            _DockIcon(
                              icon: Icons.support_agent_outlined,
                              active: false,
                              onTap: () => Navigator.of(context).pushNamed(AppRoutes.concierge),
                            ),
                            _DockIcon(
                              icon: Icons.view_in_ar,
                              active: false,
                              onTap: () {
                                Navigator.of(context).pushNamedAndRemoveUntil(
                                  AppRoutes.shell,
                                  (_) => false,
                                  arguments: const ShellArgs(initialIndex: 1),
                                );
                              },
                            ),
                            _DockIcon(
                              icon: Icons.workspace_premium_outlined,
                              active: false,
                              onTap: () => Navigator.of(context).pushNamed(AppRoutes.membership),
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
      ),
    );
  }
}

class _VaultWatchCard extends StatelessWidget {
  const _VaultWatchCard({required this.imageUrl});
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final wide = MediaQuery.sizeOf(context).width >= 900;

    return Container(
      height: 600,
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.10)),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Opacity(
            opacity: 0.60,
            child: AtelierImage(imageUrl: imageUrl, fit: BoxFit.cover),
          ),
          const _VaultGradient(),
          Padding(
            padding: const EdgeInsets.all(32),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'AVAILABLE IN 14:22:01',
                          style: GoogleFonts.robotoMono(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2.0,
                            color: scheme.primaryContainer,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Eclipse Chronograph',
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontSize: 30,
                                fontWeight: FontWeight.w700,
                                height: 1.1,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Platinum case, 42ct VVS diamonds, Tourbillon movement. 1 of 1.',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                height: 1.6,
                                color: scheme.onSurfaceVariant,
                              ),
                        ),
                        const SizedBox(height: 24),
                        _GoldCta(label: 'SET REMINDER', onTap: () {}),
                      ],
                    ),
                  ),
                  if (wide) ...[
                    const SizedBox(width: 24),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'REFERENCE',
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                letterSpacing: 2.4,
                                color: scheme.outline,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'V-BLK-001',
                          style: GoogleFonts.robotoMono(
                            fontSize: 12,
                            color: scheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VaultTrunkCard extends StatelessWidget {
  const _VaultTrunkCard({required this.imageUrl});
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      height: 600,
      decoration: BoxDecoration(
        color: _kTrunkSurface,
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.10)),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Opacity(
            opacity: 0.40,
            child: AtelierImage(imageUrl: imageUrl, fit: BoxFit.cover),
          ),
          const _VaultGradient(),
          Padding(
            padding: const EdgeInsets.all(32),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.verified_user, size: 40, color: scheme.primary),
                  const SizedBox(height: 16),
                  Text(
                    'The Sovereign Trunk',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Crafted from bespoke exotic hide with 24k gold leaf lining.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          height: 1.65,
                          color: scheme.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 24),
                  _GoldCta(label: 'APPLY FOR ACCESS', onTap: () {}, compact: true),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GenesisKeyCard extends StatefulWidget {
  const _GenesisKeyCard();

  @override
  State<_GenesisKeyCard> createState() => _GenesisKeyCardState();
}

class _GenesisKeyCardState extends State<_GenesisKeyCard> with SingleTickerProviderStateMixin {
  late final AnimationController _scan;

  @override
  void initState() {
    super.initState();
    _scan = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();
  }

  @override
  void dispose() {
    _scan.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      height: 400,
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.10)),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  colors: [
                    scheme.surfaceContainerHigh.withValues(alpha: 0.50),
                    _kPageBg,
                  ],
                  radius: 1.1,
                ),
              ),
            ),
          ),
          AnimatedBuilder(
            animation: _scan,
            builder: (context, _) {
              return Positioned(
                left: 0,
                right: 0,
                top: lerpDouble(-40, 440, _scan.value),
                child: Container(
                  height: 2,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        scheme.primary.withValues(alpha: 0.20),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(48),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 720;
                final left = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: scheme.primary.withValues(alpha: 0.10),
                      ),
                      child: Text(
                        'FUTURE RELEASE',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontSize: 10,
                              letterSpacing: 2.4,
                              fontWeight: FontWeight.w700,
                              color: scheme.primary,
                            ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Obsidian Genesis Key',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontSize: 36,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.5,
                          ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Digital authentication for all future physical releases. Permanent membership status included. Minting opens next quarter.',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            height: 1.65,
                            fontWeight: FontWeight.w300,
                            color: scheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                );

                final iconBox = Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 192,
                      height: 192,
                      decoration: BoxDecoration(
                        color: scheme.primary.withValues(alpha: 0.05),
                        border: Border.all(color: scheme.primary.withValues(alpha: 0.20)),
                      ),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          CustomPaint(painter: _GenesisStripePainter(scheme.primary)),
                          Center(
                            child: Icon(Icons.auto_awesome, size: 80, color: scheme.primary),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: -12,
                      right: -12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: scheme.surfaceContainerHighest,
                          border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.20)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.40),
                              blurRadius: 16,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Text(
                          'STATUS: ENCRYPTED',
                          style: GoogleFonts.robotoMono(
                            fontSize: 10,
                            letterSpacing: 1.0,
                            fontWeight: FontWeight.w700,
                            color: scheme.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
                );

                if (wide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(child: left),
                      iconBox,
                    ],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    left,
                    const SizedBox(height: 32),
                    iconBox,
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Subtle horizontal scan lines (HTML `repeating-linear-gradient`).
class _GenesisStripePainter extends CustomPainter {
  _GenesisStripePainter(this.gold);

  final Color gold;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = gold.withValues(alpha: 0.05)
      ..strokeWidth = 2;
    for (var y = 0.0; y < size.height; y += 4) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _VaultGradient extends StatelessWidget {
  const _VaultGradient();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF0E0E0E).withValues(alpha: 0.0),
              const Color(0xFF0E0E0E).withValues(alpha: 0.90),
            ],
          ),
        ),
      ),
    );
  }
}

class _GoldCta extends StatelessWidget {
  const _GoldCta({required this.label, required this.onTap, this.compact = false});

  final String label;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFFF2CA50), Color(0xFFD4AF37)],
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 24 : 32,
              vertical: compact ? 12 : 14,
            ),
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontSize: compact ? 10 : 12,
                    letterSpacing: 2.4,
                    fontWeight: FontWeight.w800,
                    color: scheme.onPrimary,
                  ),
            ),
          ),
        ),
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
          color: active ? scheme.primary : _kDockMuted,
          size: active ? 28 : 24,
        ),
      ),
    );
  }
}
