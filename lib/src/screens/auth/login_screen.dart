import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../routing/app_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Stack(
        children: [
          const _AmbientGlow(),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Match the prototype proportions: narrow column even on wide screens.
                final contentWidth = (constraints.maxWidth - 48).clamp(0.0, 420.0);
                return Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: SizedBox(
                      width: contentWidth,
                      child: Column(
                        children: [
                          // Scrollable content (keeps layout stable on small heights).
                          Expanded(
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.only(top: 64, bottom: 18),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  _Header(scheme: scheme),
                                  const SizedBox(height: 56),
                                  _AtelierUnderlineField(
                                    label: 'EMAIL ADDRESS',
                                    controller: _emailController,
                                    keyboardType: TextInputType.emailAddress,
                                    textInputAction: TextInputAction.next,
                                  ),
                                  const SizedBox(height: 40),
                                  _AtelierUnderlineField(
                                    label: 'PASSWORD',
                                    controller: _passwordController,
                                    obscureText: true,
                                    textInputAction: TextInputAction.done,
                                  ),
                                  const SizedBox(height: 32),
                                  _GoldPrimaryButton(
                                    label: 'SIGN IN',
                                    onPressed: () {
                                      Navigator.of(context).pushReplacementNamed(AppRoutes.story);
                                    },
                                  ),
                                  const SizedBox(height: 14),
                                  _SocialButton(
                                    icon: _SocialIcon.google,
                                    label: 'SIGN IN WITH GOOGLE',
                                    onPressed: () {},
                                  ),
                                  const SizedBox(height: 12),
                                  _SocialButton(
                                    icon: _SocialIcon.apple,
                                    label: 'SIGN IN WITH APPLE',
                                    onPressed: () {},
                                  ),
                                  const SizedBox(height: 16),
                                  LayoutBuilder(
                                    builder: (context, constraints) {
                                      final narrow = constraints.maxWidth < 460;
                                      final links = <Widget>[
                                        _MicroLink(
                                          label: 'FORGOT PASSWORD?',
                                          onPressed: () {
                                            Navigator.of(context).pushNamed(AppRoutes.forgotPassword);
                                          },
                                        ),
                                        _MicroLink(
                                          label: 'CREATE AN ACCOUNT',
                                          onPressed: () =>
                                              Navigator.of(context).pushNamed(AppRoutes.register),
                                        ),
                                      ];
                                      if (narrow) {
                                        return Column(
                                          crossAxisAlignment: CrossAxisAlignment.stretch,
                                          children: [
                                            links[0],
                                            const SizedBox(height: 10),
                                            links[1],
                                          ],
                                        );
                                      }
                                      return Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(child: links[0]),
                                          const SizedBox(width: 16),
                                          Expanded(child: links[1]),
                                        ],
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Pinned footer (matches “24px from bottom”).
                          Padding(
                            padding: const EdgeInsets.only(bottom: 24, top: 8),
                            child: Column(
                              children: [
                                Text(
                                  'ATELIER SYSTEMS © 2024',
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                        fontSize: 10,
                                        letterSpacing: 3.0,
                                        fontWeight: FontWeight.w700,
                                        color: const Color(0xFF555555),
                                      ),
                                ),
                                if (kDebugMode) ...[
                                  const SizedBox(height: 12),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pushNamed(AppRoutes.debugRoutes);
                                    },
                                    child: Text(
                                      'Screen index (debug)',
                                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                            letterSpacing: 1.2,
                                            color: Theme.of(context).colorScheme.primary,
                                          ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.scheme});

  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'ATELIER',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                letterSpacing: 14,
                fontWeight: FontWeight.w400,
                color: scheme.onSurface,
              ),
        ),
        const SizedBox(height: 10),
        Text(
          'THE ATELIER GALLERY',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                letterSpacing: 4.2,
                fontWeight: FontWeight.w600,
                color: scheme.primaryContainer.withValues(alpha: 0.9),
              ),
        ),
      ],
    );
  }
}

class _AmbientGlow extends StatelessWidget {
  const _AmbientGlow();

  @override
  Widget build(BuildContext context) {
    final gold = Theme.of(context).colorScheme.primary;
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: -140,
            right: -120,
            child: Container(
              width: 520,
              height: 520,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: gold.withValues(alpha: 0.08),
                    blurRadius: 140,
                    spreadRadius: 60,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: -140,
            left: -120,
            child: Container(
              width: 520,
              height: 520,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: gold.withValues(alpha: 0.08),
                    blurRadius: 140,
                    spreadRadius: 60,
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

class _AtelierUnderlineField extends StatefulWidget {
  const _AtelierUnderlineField({
    required this.label,
    required this.controller,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
  });

  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;

  @override
  State<_AtelierUnderlineField> createState() => _AtelierUnderlineFieldState();
}

class _AtelierUnderlineFieldState extends State<_AtelierUnderlineField> {
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() => setState(() {}));
    widget.controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hasText = widget.controller.text.trim().isNotEmpty;
    final isActive = _focusNode.hasFocus || hasText;

    final labelSmall = Theme.of(context).textTheme.labelSmall?.copyWith(
          fontSize: 12,
          letterSpacing: 1.2,
          fontWeight: FontWeight.w800,
          color: isActive
              ? scheme.primary
              : const Color(0xFFAAAAAA),
        );

    final labelLarge = Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontSize: 14,
          letterSpacing: 1.2,
          fontWeight: FontWeight.w700,
          color: const Color(0xFFAAAAAA),
        );

    return Stack(
      clipBehavior: Clip.none,
      children: [
        TextField(
          controller: widget.controller,
          focusNode: _focusNode,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          obscureText: widget.obscureText,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: scheme.onSurface.withValues(alpha: 0.92),
              ),
          cursorColor: scheme.primary,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.only(top: 18, bottom: 14),
            border: UnderlineInputBorder(
              borderSide: BorderSide(
                color: const Color(0xFF333333),
              ),
            ),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: const Color(0xFF333333),
              ),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: scheme.primary, width: 1.4),
            ),
          ),
        ),
        AnimatedPositioned(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          left: 0,
          top: isActive ? -10 : 18,
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            style: isActive
                ? (labelSmall ?? const TextStyle())
                : (labelLarge ?? const TextStyle()),
            child: Text(widget.label),
          ),
        ),
      ],
    );
  }
}

class _GoldPrimaryButton extends StatelessWidget {
  const _GoldPrimaryButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        gradient: LinearGradient(colors: [scheme.primary, scheme.primaryContainer]),
        boxShadow: [
          BoxShadow(
            color: const Color(0x4DD4AF37), // rgba(212,175,55,0.3)
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(4),
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 18),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    letterSpacing: 3.2,
                    fontWeight: FontWeight.w800,
                    color: scheme.onPrimaryContainer,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}

enum _SocialIcon { google, apple }

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final _SocialIcon icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        side: const BorderSide(color: Color(0xFF333333)),
        foregroundColor: scheme.onSurface,
        textStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
              letterSpacing: 1.4,
              fontWeight: FontWeight.w700,
              fontSize: 11,
            ),
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _SocialLogo(icon: icon),
          const SizedBox(width: 10),
          Text(label),
        ],
      ),
    );
  }
}

class _SocialLogo extends StatelessWidget {
  const _SocialLogo({required this.icon});
  final _SocialIcon icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    if (icon == _SocialIcon.apple) {
      return Icon(Icons.apple, size: 18, color: scheme.onSurface.withValues(alpha: 0.9));
    }
    // Minimal Google mark (G) to match the prototype button.
    return Text(
      'G',
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w900,
            color: scheme.onSurface.withValues(alpha: 0.9),
          ),
    );
  }
}

class _MicroLink extends StatelessWidget {
  const _MicroLink({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: scheme.onSurface.withValues(alpha: 0.6),
        textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
              letterSpacing: 1.8,
              fontWeight: FontWeight.w800,
              fontSize: 10,
            ),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      ),
      onPressed: onPressed,
      child: Text(label),
    );
  }
}

