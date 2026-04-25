import 'package:flutter/material.dart';

/// 03 Home prototype: `bg-[#353534]/80` pill — use solid translucency (no
/// [BackdropFilter]) so Windows/desktop stays sharp.
class AtelierBottomNav extends StatelessWidget {
  const AtelierBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _inactive = Color(0xFFD0C5AF);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 0, 18, 16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 448),
            child: Container(
              height: 64,
              decoration: BoxDecoration(
                color: const Color(0xFF353534).withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 60,
                    offset: const Offset(0, 30),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _Item(
                    icon: Icons.home,
                    selected: selectedIndex == 0,
                    onTap: () => onSelected(0),
                  ),
                  _Item(
                    icon: Icons.search,
                    selected: selectedIndex == 1,
                    onTap: () => onSelected(1),
                  ),
                  _Item(
                    icon: Icons.favorite,
                    selected: selectedIndex == 2,
                    onTap: () => onSelected(2),
                  ),
                  _Item(
                    icon: Icons.person,
                    selected: selectedIndex == 3,
                    onTap: () => onSelected(3),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({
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
      child: SizedBox(
        width: 44,
        height: 44,
        child: Icon(
          icon,
          color: selected ? scheme.primary : AtelierBottomNav._inactive,
          size: selected ? 30 : 26,
        ),
      ),
    );
  }
}
