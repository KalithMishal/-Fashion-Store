import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data/search_discover_showcase.dart';
import '../../routing/app_router.dart';
import '../../widgets/atelier_image.dart';
import '../../widgets/atelier_side_menu.dart';

/// Brand accents (HTML: menu [#D4AF37], active search [#f2ca50] via theme.primary).
const Color _kMenuIconGold = Color(0xFFD4AF37);

class SearchDiscoverScreen extends StatefulWidget {
  const SearchDiscoverScreen({super.key});

  @override
  State<SearchDiscoverScreen> createState() => _SearchDiscoverScreenState();
}

class _SearchDiscoverScreenState extends State<SearchDiscoverScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openCatalog(BuildContext context, {String category = 'All'}) {
    Navigator.of(context).pushNamed(
      AppRoutes.productList,
      arguments: ProductListArgs(category: category),
    );
  }

  void _search(BuildContext context, String query) {
    if (query.trim().isEmpty) {
      _openCatalog(context);
      return;
    }
    _openCatalog(context);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: scheme.surface,
      appBar: AppBar(
        toolbarHeight: 60,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(
            height: 1,
            thickness: 1,
            color: scheme.outlineVariant.withValues(alpha: 0.10),
          ),
        ),
        leading: IconButton(
          onPressed: () => AtelierSideMenu.show(context),
          icon: const Icon(Icons.menu),
          color: _kMenuIconGold,
          tooltip: 'Menu',
        ),
        title: Text(
          'ATELIER',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: 8.0,
                color: scheme.onSurface,
              ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: scheme.primary),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 32, 24, 120),
        children: [
          _SearchField(
            controller: _controller,
            onSubmit: (v) => _search(context, v),
          ),
          const SizedBox(height: 48),
          Text(
            'RECENT SEARCHES',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontSize: 12,
                  letterSpacing: 3.6,
                  fontWeight: FontWeight.w600,
                  color: scheme.primary,
                ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _SearchTag(
                label: 'CHRONOGRAPHS',
                onTap: () {
                  _controller.text = 'Chronographs';
                  _search(context, _controller.text);
                },
              ),
              _SearchTag(
                label: 'SILK',
                onTap: () {
                  _controller.text = 'Silk';
                  _search(context, _controller.text);
                },
              ),
              _SearchTag(
                label: 'ATELIER',
                onTap: () {
                  _controller.text = 'Atelier';
                  _search(context, _controller.text);
                },
              ),
              _SearchTag(
                label: 'VELVET',
                onTap: () {
                  _controller.text = 'Velvet';
                  _search(context, _controller.text);
                },
              ),
            ],
          ),
          const SizedBox(height: 48),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'TRENDING NOW',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 12,
                      letterSpacing: 3.6,
                      fontWeight: FontWeight.w600,
                      color: scheme.onSurfaceVariant,
                    ),
              ),
              InkWell(
                onTap: () => _openCatalog(context),
                child: Container(
                  padding: const EdgeInsets.only(bottom: 2),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: scheme.primary.withValues(alpha: 0.40),
                        width: 1,
                      ),
                    ),
                  ),
                  child: Text(
                    'VIEW COLLECTION',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontSize: 10,
                          letterSpacing: 2.0,
                          fontWeight: FontWeight.w600,
                          color: scheme.primary,
                        ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          _TrendingBento(
            onOpenChronographs: () => _openCatalog(context, category: 'Watches'),
            onOpenRawSilk: () => _openCatalog(context, category: 'Handbags'),
          ),
          const SizedBox(height: 16),
          _KeywordRow(
            title: 'Italian Leather Goods',
            onTap: () => _search(context, 'Italian Leather Goods'),
          ),
          _KeywordRow(
            title: 'Minimalist Fragrances',
            onTap: () => _search(context, 'Minimalist Fragrances'),
          ),
          _KeywordRow(
            title: 'Handcrafted Glassware',
            onTap: () => _search(context, 'Handcrafted Glassware'),
          ),
          const SizedBox(height: 48),
          _FlashSaleCard(
            onCopy: () async {
              await Clipboard.setData(const ClipboardData(text: 'LUXE20'));
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Coupon code copied: LUXE20')),
              );
            },
            onShopNow: () => _openCatalog(context),
          ),
        ],
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller, required this.onSubmit});

  final TextEditingController controller;
  final ValueChanged<String> onSubmit;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    const high = Color(0xFF2A2A2A);

    return Stack(
      alignment: Alignment.centerRight,
      children: [
        TextField(
          controller: controller,
          onSubmitted: onSubmit,
          cursorColor: scheme.primary,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontSize: 24,
                fontWeight: FontWeight.w300,
                letterSpacing: -0.2,
                color: scheme.onSurface,
              ),
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: high,
            hintText: 'Search the gallery...',
            hintStyle: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontSize: 24,
                  fontWeight: FontWeight.w300,
                  color: scheme.onSurfaceVariant.withValues(alpha: 0.40),
                ),
            border: UnderlineInputBorder(
              borderSide: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.30)),
            ),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.30)),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: scheme.primary, width: 1),
            ),
            contentPadding: const EdgeInsets.fromLTRB(0, 24, 44, 24),
          ),
        ),
        IconButton(
          onPressed: () => onSubmit(controller.text),
          icon: Icon(
            Icons.arrow_forward,
            color: scheme.onSurfaceVariant.withValues(alpha: 0.50),
          ),
        ),
      ],
    );
  }
}

class _SearchTag extends StatelessWidget {
  const _SearchTag({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.30)),
          ),
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontSize: 11,
                  letterSpacing: 2.4,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ),
      ),
    );
  }
}

class _TrendingBento extends StatelessWidget {
  const _TrendingBento({
    required this.onOpenChronographs,
    required this.onOpenRawSilk,
  });

  final VoidCallback onOpenChronographs;
  final VoidCallback onOpenRawSilk;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    const low = Color(0xFF1C1B1B);

    Widget card({
      required String eyebrow,
      required String title,
      required Widget image,
      required VoidCallback onTap,
    }) {
      return Material(
        color: low,
        child: InkWell(
          onTap: onTap,
          child: AspectRatio(
            aspectRatio: 3 / 4,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Opacity(
                  opacity: 0.60,
                  child: image,
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        const Color(0xFF0E0E0E).withValues(alpha: 0.90),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 16,
                  bottom: 16,
                  right: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        eyebrow.toUpperCase(),
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontSize: 9,
                              letterSpacing: 2.4,
                              fontWeight: FontWeight.w700,
                              color: scheme.primary,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontSize: 18,
                              fontWeight: FontWeight.w300,
                              letterSpacing: -0.2,
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.10)),
                ),
                child: card(
                  eyebrow: 'Luxury',
                  title: 'Chronographs',
                  image: AtelierImage(imageUrl: kSearchTrendChronographsUrl, fit: BoxFit.cover),
                  onTap: onOpenChronographs,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.10)),
                ),
                child: card(
                  eyebrow: 'Textiles',
                  title: 'Raw Silk',
                  image: ColorFiltered(
                    colorFilter: const ColorFilter.mode(Color(0x66402010), BlendMode.modulate),
                    child: AtelierImage(imageUrl: kSearchTrendRawSilkUrl, fit: BoxFit.cover),
                  ),
                  onTap: onOpenRawSilk,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _KeywordRow extends StatelessWidget {
  const _KeywordRow({required this.title, required this.onTap});

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Material(
      color: scheme.surface,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: Colors.white.withValues(alpha: 0.10)),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.w300,
                        letterSpacing: -0.2,
                      ),
                ),
              ),
              Icon(
                Icons.trending_up,
                color: scheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FlashSaleCard extends StatelessWidget {
  const _FlashSaleCard({required this.onCopy, required this.onShopNow});

  final VoidCallback onCopy;
  final VoidCallback onShopNow;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    const high = Color(0xFF2A2A2A);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(32, 40, 32, 32),
          decoration: BoxDecoration(
            color: high,
            border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.20)),
          ),
          child: Column(
            children: [
              Text(
                'LIMITED ENGAGEMENT',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 10,
                      letterSpacing: 5.0,
                      fontWeight: FontWeight.w700,
                      color: scheme.primary,
                    ),
              ),
              const SizedBox(height: 16),
              Text(
                'THE FLASH SALE',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontSize: 36,
                      fontWeight: FontWeight.w300,
                      letterSpacing: -0.5,
                    ),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const _TimeBlock(value: '04', unit: 'HOURS'),
                  _TimeColon(color: scheme.primary.withValues(alpha: 0.40)),
                  const _TimeBlock(value: '12', unit: 'MINS'),
                  _TimeColon(color: scheme.primary.withValues(alpha: 0.40)),
                  const _TimeBlock(value: '45', unit: 'SECS'),
                ],
              ),
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                decoration: BoxDecoration(
                  color: scheme.surface.withValues(alpha: 0.92),
                  border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.30)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'CODE:',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            fontSize: 10,
                            letterSpacing: 3.0,
                            color: scheme.onSurfaceVariant.withValues(alpha: 0.70),
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'LUXE20',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            letterSpacing: 4.0,
                            color: scheme.primary,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: onCopy,
                      child: Icon(
                        Icons.content_copy,
                        size: 14,
                        color: scheme.primary.withValues(alpha: 0.60),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 240),
                  child: SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: scheme.primary,
                        foregroundColor: scheme.onPrimary,
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                        padding: EdgeInsets.zero,
                      ),
                      onPressed: onShopNow,
                      child: Text(
                        'SHOP NOW',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontSize: 10,
                              letterSpacing: 4.0,
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: Icon(
            Icons.hourglass_empty,
            size: 88,
            color: scheme.primary.withValues(alpha: 0.20),
          ),
        ),
      ],
    );
  }
}

class _TimeBlock extends StatelessWidget {
  const _TimeBlock({required this.value, required this.unit});

  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontSize: 48,
                fontWeight: FontWeight.w200,
                letterSpacing: -1.2,
                height: 1.0,
                color: scheme.onSurface,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          unit,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontSize: 8,
                letterSpacing: 2.4,
                color: scheme.onSurfaceVariant,
              ),
        ),
      ],
    );
  }
}

class _TimeColon extends StatelessWidget {
  const _TimeColon({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Text(
        ':',
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontSize: 36,
              fontWeight: FontWeight.w100,
              height: 1.0,
              color: color,
            ),
      ),
    );
  }
}
