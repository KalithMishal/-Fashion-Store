import 'package:flutter/material.dart';

import '../../data/concierge_showcase.dart';
import '../../routing/app_router.dart';
import '../../widgets/atelier_image.dart';

class ConciergeScreen extends StatefulWidget {
  const ConciergeScreen({super.key});

  @override
  State<ConciergeScreen> createState() => _ConciergeScreenState();
}

class _ConciergeScreenState extends State<ConciergeScreen> {
  final _controller = TextEditingController();
  final _scroll = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    _scroll.dispose();
    super.dispose();
  }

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
                title: Text(
                  'ATELIER',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 20,
                        letterSpacing: 10.0,
                        fontWeight: FontWeight.w300,
                      ),
                ),
                centerTitle: true,
                actions: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pushNamed(AppRoutes.cart),
                    icon: Icon(Icons.shopping_bag_outlined, color: scheme.primary),
                  ),
                ],
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                  child: const _StylistHeader(),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 120),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final wide = constraints.maxWidth >= 1024;
                      if (!wide) {
                        return Column(
                          children: [
                            _ChatCard(controller: _controller, scroll: _scroll),
                            const SizedBox(height: 24),
                            const _Recommendations(),
                          ],
                        );
                      }

                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 7, child: _ChatCard(controller: _controller, scroll: _scroll)),
                          const SizedBox(width: 32),
                          const Expanded(flex: 5, child: _Recommendations()),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
          ),

          // Bottom dock (no blur: keep Windows crisp).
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
                      color: const Color(0xEB131313),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(0),
                        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.10)),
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
                            _DockIcon(icon: Icons.support_agent, active: true, onTap: () {}),
                            _DockIcon(
                              icon: Icons.view_in_ar,
                              active: false,
                              onTap: () => Navigator.of(context).pushNamed(AppRoutes.arFittingRoom),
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

class _StylistHeader extends StatelessWidget {
  const _StylistHeader();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 32),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _AvatarWithStatus(url: kConciergeStylistAvatarUrl),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PERSONAL STYLIST',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            fontSize: 12,
                            letterSpacing: 2.4,
                            fontWeight: FontWeight.w600,
                            color: scheme.primary,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Alexander Voss',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontSize: 30,
                            fontWeight: FontWeight.w300,
                            letterSpacing: -0.2,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Available for styling consultations',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            fontWeight: FontWeight.w300,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: scheme.primary),
                  foregroundColor: scheme.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                  shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                ),
                onPressed: () {},
                child: Text(
                  'BOOK PRIVATE VIEWING',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontSize: 10,
                        letterSpacing: 2.2,
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ),
            ],
          ),
        ),
        Divider(color: scheme.outlineVariant.withValues(alpha: 0.15), height: 1),
      ],
    );
  }
}

class _AvatarWithStatus extends StatelessWidget {
  const _AvatarWithStatus({required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Stack(
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: scheme.primary.withValues(alpha: 0.20)),
          ),
          child: ClipOval(
            child: ColorFiltered(
              colorFilter: const ColorFilter.matrix(<double>[
                0.33, 0.33, 0.33, 0, 0,
                0.33, 0.33, 0.33, 0, 0,
                0.33, 0.33, 0.33, 0, 0,
                0, 0, 0, 1, 0,
              ]),
              child: AtelierImage(imageUrl: url, fit: BoxFit.cover),
            ),
          ),
        ),
        Positioned(
          right: 4,
          bottom: 4,
          child: Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              color: scheme.primary,
              shape: BoxShape.circle,
              border: Border.all(color: scheme.surface, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}

class _ChatCard extends StatelessWidget {
  const _ChatCard({required this.controller, required this.scroll});

  final TextEditingController controller;
  final ScrollController scroll;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 560,
      child: Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1C1B1B),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.12)),
      ),
      child: Column(
        children: [
          Expanded(
            child: ListView(
              controller: scroll,
              padding: const EdgeInsets.all(16),
              children: const [
                _MsgFromStylist(time: '10:24 AM', text: "Good morning, Alexander. I've curated three specific looks for your upcoming gala in Zurich. The focus is on textural depth and architectural silhouettes. Shall we review them?"),
                SizedBox(height: 18),
                _MsgFromUser(time: '10:26 AM', text: "That sounds perfect. I'm particularly interested in the obsidian-toned fabrics we discussed last month."),
                SizedBox(height: 18),
                _MsgFromStylist(
                  time: '10:28 AM',
                  text:
                      "Understood. Here is a preview of the silk-wool blend we've sourced from the Biella mills. It has an incredible matte finish that absorbs light beautifully.",
                  attachmentUrl: kConciergeFabricAttachmentUrl,
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF2A2A2A),
              border: Border(
                top: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.16)),
              ),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.add, color: scheme.primary),
                ),
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: 'TYPE YOUR REQUEST…',
                      hintStyle: TextStyle(
                        color: scheme.onSurfaceVariant.withValues(alpha: 0.55),
                        letterSpacing: 1.8,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.send, color: scheme.primary),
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

class _MsgFromStylist extends StatelessWidget {
  const _MsgFromStylist({
    required this.time,
    required this.text,
    this.attachmentUrl,
  });

  final String time;
  final String text;
  final String? attachmentUrl;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ALEXANDER • $time',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    letterSpacing: 1.6,
                    color: scheme.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF333333),
                border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.12)),
              ),
              child: Text(
                text,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.6),
              ),
            ),
            if (attachmentUrl != null) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(0),
                child: ColorFiltered(
                  colorFilter: const ColorFilter.matrix(<double>[
                    0.33, 0.33, 0.33, 0, 0,
                    0.33, 0.33, 0.33, 0, 0,
                    0.33, 0.33, 0.33, 0, 0,
                    0, 0, 0, 1, 0,
                  ]),
                  child: Opacity(
                    opacity: 0.50,
                    child: AtelierImage(
                      imageUrl: attachmentUrl!,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MsgFromUser extends StatelessWidget {
  const _MsgFromUser({required this.time, required this.text});

  final String time;
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Align(
      alignment: Alignment.centerRight,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'YOU • $time',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    letterSpacing: 1.6,
                    color: scheme.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 8),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [scheme.primary, scheme.primaryContainer]),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Text(
                  text,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        height: 1.6,
                        color: scheme.onPrimary,
                        fontWeight: FontWeight.w600,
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

class _Recommendations extends StatelessWidget {
  const _Recommendations();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ALEXANDER • JUST NOW',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      letterSpacing: 1.6,
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(14),
                color: const Color(0xFF333333),
                child: Text(
                  "Based on our discussion, I've unlocked the winter atelier archive for you.",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.6),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'THE ZURICH SELECTION',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                letterSpacing: 4.0,
                fontWeight: FontWeight.w800,
                color: scheme.primary,
              ),
        ),
        const SizedBox(height: 12),
        _RecCard(
          title: 'The Midnight Peak',
          subtitle: 'LOOK 01',
          imageUrl: kConciergeZurichSuitUrl,
        ),
        const SizedBox(height: 18),
        _RecCard(
          title: 'Obsidian Chrono',
          subtitle: 'ESSENTIAL ACCESSORY',
          imageUrl: kConciergeZurichWatchUrl,
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHighest.withValues(alpha: 0.22),
            border: Border.all(color: scheme.primary.withValues(alpha: 0.12)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Vault Access',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w300,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'As a Black Tier member, you have early access to the winter atelier archive before the general collection release.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      height: 1.6,
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w300,
                    ),
              ),
              const SizedBox(height: 14),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: scheme.primary,
                  side: BorderSide(color: scheme.primary.withValues(alpha: 0.35)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                ),
                onPressed: () => Navigator.of(context).pushNamed(AppRoutes.vault),
                child: Text(
                  'ENTER THE ARCHIVE',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        letterSpacing: 2.6,
                        fontWeight: FontWeight.w900,
                      ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RecCard extends StatelessWidget {
  const _RecCard({required this.title, required this.subtitle, required this.imageUrl});

  final String title;
  final String subtitle;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: () {},
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 4 / 5,
            child: Stack(
              fit: StackFit.expand,
              children: [
                AtelierImage(imageUrl: imageUrl, fit: BoxFit.cover, grayscale: true),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        scheme.surface.withValues(alpha: 0.9),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 14,
                  right: 14,
                  bottom: 14,
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w300,
                          letterSpacing: 0.8,
                        ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                subtitle,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      letterSpacing: 2.2,
                      color: scheme.onSurfaceVariant,
                    ),
              ),
              const Spacer(),
              Icon(Icons.north_east, size: 18, color: scheme.primary),
            ],
          ),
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
          color: active ? scheme.primary : const Color(0xFFAAAAAA),
          size: active ? 28 : 26,
        ),
      ),
    );
  }
}

