import 'package:flutter/material.dart';

import '../../routing/app_router.dart';
import '../../widgets/atelier_image.dart';
import '../../widgets/prototype_image_page.dart';

class AtelierStoryScreen extends StatelessWidget {
  const AtelierStoryScreen({super.key});

  // Images pulled from the Stitch/Tailwind export (same sources as your HTML).
  static const _heroImage =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuAsjigER8wkgcKkMYhWyzsvxq_pRkHFPpeO7w3kHMBDOuI2whqY18KGfeJUeul6CHg8fVVyPPy06II1bQX5f-L2ke8wjLPJs4XYjFIBHhCXwl3ng3fTqTQZIkdLqlKhBKRD49nzm0pIzehA877gbM5FX-f2V76NwPQLtC5ThiNA36x5o9uTE5tNBUSxuX467au2OaJ7XaJiH_CER7S6tZMuEOijRMwMgAruqgzIr68ZxhyAZZFrR_p94BpF-r5aEjddQlnXFE56QZs';
  static const _meaningImage =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuAuHWcav269PG2VWxmNawlYtXFBlb0HKio6H3MlQN65lJOxxrMRCRnbcGRGMa-AfeMdkn_jl3NRd1zUAdf4F2F0DWnBUHEMf87tDNPpkgBR7Wx0-mFH8O4dEwzv4lFSZSpTi-bCWr6vEYCbMfKXh4ojruGlZpHzYzTsDXeK5ZsYQUgAnRC7kFLA0jtbXTzo9ExniDNkVRSGB-6lrdkrYXt4w_u4YjC7Y7MEmhQxeuuBrboHbfGSXdiU6GvcZ9Fd43ULXHHFXAuQL0Y';
  static const _bentoImage =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuBT6z3rbpEIX44umcm4l_WCt1ptU9RaBnHUOgZMjewUDjQElfs0vVOLt6qJugmVDRfg6XhU5fypxyA50qGzgfz1DEmpVckGjmxD4X3h8LqiUieaxMOtGYUzPOqqIese0O2anYhlUsew9NtgxGv-e1oj1z1ztTbDb4wwC_cFJ7HZsQn9bSQXIlO9RAPCeBvna4BJSO2q-Ui3mmCTTBWZPRMUuvOBHpV_yLPovbdQV06rJ4c7Er3b9EMliPumM1TVtyiaLxStiaBW_bs';
  static const _storyExact = 'assets/images/story_02_exact.png';
  static const bool _imageOnly = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _imageOnly ? const _StoryImageOnly() : _StoryRichUi(heroImage: _heroImage, meaningImage: _meaningImage, bentoImage: _bentoImage),
    );
  }
}

class _StoryImageOnly extends StatelessWidget {
  const _StoryImageOnly();

  static const _asset = AtelierStoryScreen._storyExact;

  @override
  Widget build(BuildContext context) {
    return PrototypeImagePage(
      assetPath: _asset,
      tapZones: [
        // Primary CTA button area (approx).
        PrototypeTapZone(
          rect: const Rect.fromLTWH(24 / 390, (844 - 82 - 56) / 844, (390 - 48) / 390, 56 / 844),
          onTap: () {
            Navigator.of(context).pushNamedAndRemoveUntil(
              AppRoutes.shell,
              (_) => false,
              arguments: const ShellArgs(initialIndex: 0),
            );
          },
        ),
      ],
    );
  }
}

class _StoryRichUi extends StatelessWidget {
  const _StoryRichUi({
    required this.heroImage,
    required this.meaningImage,
    required this.bentoImage,
  });

  final String heroImage;
  final String meaningImage;
  final String bentoImage;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    const hPad = 24.0;

    return Stack(
      children: [
        CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              automaticallyImplyLeading: false,
              toolbarHeight: 80,
              // IMPORTANT (Windows): avoid BackdropFilter on the whole app bar — it blurs
              // underlying content and makes the whole page look soft. Tailwind's
              // `backdrop-blur-xl` is approximated with translucent solid color.
              backgroundColor: const Color(0xFF131313).withValues(alpha: 0.92),
              elevation: 0,
              titleSpacing: 0,
              title: Text(
                'ATELIER',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 4.8, // ~0.2em at 24px
                      color: scheme.primary,
                    ),
              ),
              centerTitle: true,
              leading: IconButton(
                onPressed: () {},
                icon: Icon(Icons.menu, color: scheme.primary),
                tooltip: 'Menu',
              ),
              actions: [
                IconButton(
                  onPressed: () => Navigator.of(context).pushNamed(AppRoutes.cart),
                  icon:
                      Icon(Icons.shopping_bag_outlined, color: scheme.primary),
                  tooltip: 'Cart',
                ),
              ],
            ),
            SliverToBoxAdapter(child: _Hero(imageUrl: heroImage, hPad: hPad)),
            SliverToBoxAdapter(child: _MeaningSection(imageUrl: meaningImage)),
            SliverToBoxAdapter(child: _BentoSection(imageUrl: bentoImage)),
            const SliverToBoxAdapter(child: _QuoteSection()),
            const SliverToBoxAdapter(child: _CtaSection()),
            const SliverToBoxAdapter(child: SizedBox(height: 140)),
          ],
        ),
        const _PillBottomNav(),
      ],
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.imageUrl, required this.hPad});
  final String imageUrl;
  final double hPad;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final w = MediaQuery.sizeOf(context).width;
    final headlineSize = w < 420 ? 46.0 : 56.0;

    return SizedBox(
      height: 795,
      child: Stack(
        fit: StackFit.expand,
        children: [
          AtelierImage(imageUrl: imageUrl, fit: BoxFit.cover),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  const Color(0xFF131313).withValues(alpha: 0.40),
                  const Color(0xFF131313),
                ],
                stops: const [0.0, 0.62, 1.0],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(hPad, 0, hPad, 80),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'BORN OF FIRE',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            fontSize: 10,
                            letterSpacing: 4.0, // 0.4em in HTML
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFFD4AF37),
                          ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'DEPTH.\nPRECISION.\nAUTHORITY.',
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            fontSize: headlineSize,
                            height: 0.9,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.8,
                            color: scheme.onSurface,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'ATELIER is a volcanic glass, formed when lava cools with breathless speed. '
                      'It represents a state of being: silent, sharp, and undeniably profound.',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 18,
                            height: 1.6,
                            color: scheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MeaningSection extends StatelessWidget {
  const _MeaningSection({required this.imageUrl});
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      color: scheme.surface,
      padding: const EdgeInsets.fromLTRB(24, 64, 24, 64),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 900;

          final text = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'The Meaning',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 10,
                      letterSpacing: 2.0,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFFD4AF37),
                    ),
              ),
              const SizedBox(height: 14),
              Text.rich(
                TextSpan(
                  text: 'A Mirror for the ',
                  children: [
                    TextSpan(
                      text: 'Exceptional.',
                      style: const TextStyle(color: Color(0xFFD4AF37)),
                    ),
                  ],
                ),
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                      color: Colors.white,
                    ),
              ),
              const SizedBox(height: 22),
              Text(
                "At the core of ATELIER lies a commitment to materiality. We don't just build; we curate. "
                "Our name is our manifesto. Just as obsidian glass was once used for the sharpest tools and most reflective mirrors, "
                "our brand serves as the precision instrument for your digital presence.",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 14,
                      height: 1.6,
                      color: const Color(0xFFAAAAAA),
                    ),
              ),
              const SizedBox(height: 14),
              Text(
                'We embrace the void. In a world of digital noise, ATELIER is the quiet room. '
                'It is the weight of polished stone in the palm of your hand. '
                'It is the authority that comes not from shouting, but from knowing.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 14,
                      height: 1.6,
                      color: const Color(0xFFAAAAAA),
                    ),
              ),
            ],
          );

          final image = Stack(
            children: [
              AspectRatio(
                aspectRatio: 3 / 4,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: ColorFiltered(
                    colorFilter: const ColorFilter.matrix(<double>[
                      0.2126, 0.7152, 0.0722, 0, 0,
                      0.2126, 0.7152, 0.0722, 0, 0,
                      0.2126, 0.7152, 0.0722, 0, 0,
                      0, 0, 0, 1, 0,
                    ]),
                    child: AtelierImage(imageUrl: imageUrl, fit: BoxFit.cover),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                bottom: 0,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer.withValues(alpha: 0.88),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.2)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '02',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w900,
                                color: scheme.onPrimaryContainer,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'THE ATELIER STORY',
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                letterSpacing: 2.4,
                                fontWeight: FontWeight.w800,
                                color: scheme.onPrimaryContainer,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );

          if (!wide) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                text,
                const SizedBox(height: 22),
                image,
              ],
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 7, child: text),
              const SizedBox(width: 24),
              Expanded(flex: 5, child: image),
            ],
          );
        },
      ),
    );
  }
}

class _BentoSection extends StatelessWidget {
  const _BentoSection({required this.imageUrl});
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      color: scheme.surfaceContainerHighest.withValues(alpha: 0.25),
      padding: const EdgeInsets.fromLTRB(24, 64, 24, 64),
      child: Column(
        children: [
          Text(
            'Materiality & Essence',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Text(
              'Our design language is built on the physical properties of our namesake.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    height: 1.6,
                    color: scheme.onSurfaceVariant,
                  ),
            ),
          ),
          const SizedBox(height: 26),
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 900;
              final spacing = 14.0;

              final card1 = _Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Icon(Icons.layers_outlined, size: 46, color: scheme.primary),
                          const SizedBox(height: 14),
                          Text(
                            'THE TONAL LAYER',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.3,
                                ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "We reject the artificiality of lines. Instead, we use the depth of charcoal and the weight of shadows. "
                            "Our interface lives in a three-dimensional space where height is defined by light, not borders.",
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  height: 1.6,
                                  color: scheme.onSurfaceVariant,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _Dot(color: const Color(0xFF0E0E0E)),
                          const SizedBox(width: 8),
                          _Dot(color: const Color(0xFF1C1B1B)),
                          const SizedBox(width: 8),
                          _Dot(color: scheme.surface),
                          const SizedBox(width: 8),
                          _Dot(color: scheme.surfaceContainerHighest.withValues(alpha: 0.7)),
                        ],
                      ),
                    ],
                  ),
                ),
              );

              final card2 = _GlassCard(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.blur_on_outlined, size: 46, color: scheme.primary),
                      const SizedBox(height: 14),
                      Text(
                        'GLASSMORPHISM',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.3,
                            ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'The interface acts as a semi-transparent veil, allowing the content to bleed through like light through obsidian.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              height: 1.6,
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),
              );

              final card3 = _Card(
                color: const Color(0xFF1C1B1B),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'CREATIVE NORTH STAR',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              letterSpacing: 3.0,
                              fontWeight: FontWeight.w800,
                              color: scheme.primary,
                            ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Intentional\nAtmosphere',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w900,
                              height: 1.0,
                            ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Every pixel is a choice. We don't fill space; we curate it. "
                        "Our goal is to create an editorial experience that feels high-fashion and authoritative.",
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              height: 1.6,
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),
              );

              final card4 = _ImageCard(
                imageUrl: imageUrl,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'The Gallery Concept',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w900,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'The UI is not a tool; it is a space. We treat your data like art on a museum wall—worthy of focus and reverence.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              height: 1.6,
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),
              );

              if (!wide) {
                return Column(
                  children: [
                    SizedBox(height: 380, child: card1),
                    SizedBox(height: spacing),
                    SizedBox(height: 280, child: card2),
                    SizedBox(height: spacing),
                    SizedBox(height: 280, child: card3),
                    SizedBox(height: spacing),
                    SizedBox(height: 380, child: card4),
                  ],
                );
              }

              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(flex: 2, child: SizedBox(height: 400, child: card1)),
                      SizedBox(width: spacing),
                      Expanded(child: SizedBox(height: 400, child: card2)),
                    ],
                  ),
                  SizedBox(height: spacing),
                  Row(
                    children: [
                      Expanded(child: SizedBox(height: 360, child: card3)),
                      SizedBox(width: spacing),
                      Expanded(flex: 2, child: SizedBox(height: 360, child: card4)),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _QuoteSection extends StatelessWidget {
  const _QuoteSection();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 64, 24, 64),
      child: Column(
        children: [
          Icon(Icons.format_quote, size: 62, color: scheme.primaryContainer.withValues(alpha: 0.22)),
          const SizedBox(height: 18),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 840),
            child: Text(
              '"Luxury is not the presence of many things, but the absence of the unnecessary. ATELIER is the ultimate expression of that absence."',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w300,
                    height: 1.15,
                  ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            '— THE ATELIER DESIGN GROUP',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  letterSpacing: 2.8,
                  fontWeight: FontWeight.w800,
                  color: scheme.primary,
                ),
          ),
        ],
      ),
    );
  }
}

class _CtaSection extends StatelessWidget {
  const _CtaSection();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [scheme.primary, scheme.primaryContainer],
          ),
        ),
        child: Column(
          children: [
            Text(
              'JOIN THE LEGACY.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.6,
                    color: scheme.onPrimaryContainer,
                  ),
            ),
            const SizedBox(height: 14),
            Text(
              'Experience the depth of intentional design. Let us curate your journey through the digital void.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    height: 1.6,
                    color: scheme.onPrimaryContainer.withValues(alpha: 0.85),
                  ),
            ),
            const SizedBox(height: 20),
            LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 600;
                final buttons = [
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: scheme.primary,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                    ),
                    onPressed: () {
                      Navigator.of(context).pushNamedAndRemoveUntil(
                        AppRoutes.shell,
                        (_) => false,
                        arguments: const ShellArgs(initialIndex: 0),
                      );
                    },
                    child: const Text('EXPLORE THE COLLECTION'),
                  ),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: scheme.onPrimaryContainer,
                      side: BorderSide(color: scheme.onPrimaryContainer.withValues(alpha: 0.3)),
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                    ),
                    onPressed: () {},
                    child: const Text('OUR PROCESS'),
                  ),
                ];

                if (!wide) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final b in buttons) ...[
                        SizedBox(width: double.infinity, child: b),
                        const SizedBox(height: 12),
                      ],
                    ],
                  );
                }

                return Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: buttons,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _PillBottomNav extends StatelessWidget {
  const _PillBottomNav();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Positioned(
      left: 0,
      right: 0,
      bottom: 12,
      child: SafeArea(
        top: false,
        child: Center(
          child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(maxWidth: 520),
            margin: const EdgeInsets.symmetric(horizontal: 18),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF2A2A2A).withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.15)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.45),
                  blurRadius: 36,
                  offset: const Offset(0, 16),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _PillIconButton(
                  icon: Icons.auto_awesome_outlined,
                  selected: false,
                  onTap: () => Navigator.of(context).pushNamedAndRemoveUntil(
                    AppRoutes.shell,
                    (_) => false,
                    arguments: const ShellArgs(initialIndex: 0),
                  ),
                ),
                _PillIconButton(
                  icon: Icons.explore_outlined,
                  selected: false,
                  onTap: () => Navigator.of(context).pushNamedAndRemoveUntil(
                    AppRoutes.shell,
                    (_) => false,
                    arguments: const ShellArgs(initialIndex: 1),
                  ),
                ),
                _PillIconButton(
                  icon: Icons.collections_outlined,
                  selected: false,
                  onTap: () => Navigator.of(context).pushNamedAndRemoveUntil(
                    AppRoutes.shell,
                    (_) => false,
                    arguments: const ShellArgs(initialIndex: 2),
                  ),
                ),
                _PillIconButton(
                  icon: Icons.person,
                  selected: true,
                  onTap: () => Navigator.of(context).pushNamedAndRemoveUntil(
                    AppRoutes.shell,
                    (_) => false,
                    arguments: const ShellArgs(initialIndex: 3),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PillIconButton extends StatelessWidget {
  const _PillIconButton({
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: selected
            ? BoxDecoration(
                color: const Color(0xFF353534).withValues(alpha: 0.50),
                shape: BoxShape.circle,
              )
            : null,
        child: Icon(
          icon,
          size: 28,
          color: selected
              ? scheme.primary
              : const Color(0xFFAAAAAA),
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child, this.color});
  final Widget child;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: color ?? scheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.12)),
      ),
      child: child,
    );
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // Approximate Tailwind `bg-surface-variant/40 glass-blur` without backdrop blur
        // (backdrop blur can soften text underneath on some desktop backends).
        color: const Color(0xFF353534).withValues(alpha: 0.40),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: child,
    );
  }
}

class _ImageCard extends StatelessWidget {
  const _ImageCard({required this.imageUrl, required this.child});
  final String imageUrl;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Stack(
        fit: StackFit.expand,
        children: [
          AtelierImage(imageUrl: imageUrl, fit: BoxFit.cover),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  scheme.surface.withValues(alpha: 0.9),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

