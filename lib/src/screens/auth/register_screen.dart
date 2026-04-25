import 'package:flutter/material.dart';

import '../../routing/app_router.dart';

/// 16 Create Account — refined Stitch HTML (no backdrop blur on header for Windows).
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      body: Stack(
        children: [
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final w = (constraints.maxWidth - 48).clamp(0.0, 448.0);
                return Align(
                  alignment: Alignment.topCenter,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 88, 24, 32),
                    child: SizedBox(
                      width: w,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 8),
                          Text(
                            'Create Account',
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w300,
                                  letterSpacing: 0.5,
                                  color: scheme.onSurface,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Join the curated gallery of luxury experiences.',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                  height: 1.5,
                                  fontSize: 14,
                                ),
                          ),
                          const SizedBox(height: 40),
                          _MinimalField(
                            label: 'FULL NAME',
                            controller: _nameController,
                            keyboardType: TextInputType.name,
                            textInputAction: TextInputAction.next,
                          ),
                          const SizedBox(height: 36),
                          _MinimalField(
                            label: 'EMAIL ADDRESS',
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                          ),
                          const SizedBox(height: 36),
                          _PasswordMinimalField(
                            label: 'PASSWORD',
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            onToggleVisibility: () {
                              setState(() => _obscurePassword = !_obscurePassword);
                            },
                          ),
                          const SizedBox(height: 48),
                          _GoldGradientCta(
                            label: 'JOIN THE LEGACY',
                            onPressed: () {
                              Navigator.of(context).pushNamedAndRemoveUntil(
                                AppRoutes.story,
                                (_) => false,
                              );
                            },
                          ),
                          const SizedBox(height: 22),
                          Center(
                            child: TextButton(
                              onPressed: () {
                                Navigator.of(context).pushReplacementNamed(AppRoutes.login);
                              },
                              style: TextButton.styleFrom(
                                foregroundColor: scheme.onSurfaceVariant,
                              ),
                              child: Text.rich(
                                TextSpan(
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        color: scheme.onSurfaceVariant,
                                        fontSize: 14,
                                      ),
                                  children: [
                                    const TextSpan(text: 'Already have an account? '),
                                    TextSpan(
                                      text: 'Sign In',
                                      style: TextStyle(
                                        color: scheme.onSurface,
                                        decoration: TextDecoration.underline,
                                        decorationColor: scheme.primary.withValues(alpha: 0.5),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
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

          // Fixed header — solid translucency only (no BackdropFilter).
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: SafeArea(
              bottom: false,
              child: Container(
                height: 64,
                color: const Color(0xFF131313).withValues(alpha: 0.92),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(Icons.arrow_back, color: Color(0xFFAAAAAA)),
                      tooltip: 'Back',
                    ),
                    Expanded(
                      child: Text(
                        'ATELIER',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 4.8,
                              color: scheme.onSurface,
                            ),
                      ),
                    ),
                    const SizedBox(width: 48),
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

class _MinimalField extends StatefulWidget {
  const _MinimalField({
    required this.label,
    required this.controller,
    this.keyboardType,
    this.textInputAction,
  });

  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  @override
  State<_MinimalField> createState() => _MinimalFieldState();
}

class _MinimalFieldState extends State<_MinimalField> {
  late final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
    widget.controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hasText = widget.controller.text.isNotEmpty;
    final up = _focus.hasFocus || hasText;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: const BoxDecoration(
            color: Color(0xFF2A2A2A),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(2),
              topRight: Radius.circular(2),
            ),
          ),
          child: TextField(
            controller: widget.controller,
            focusNode: _focus,
            keyboardType: widget.keyboardType,
            textInputAction: widget.textInputAction,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: scheme.onSurface,
                ),
            cursorColor: scheme.primary,
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.fromLTRB(8, 22, 8, 12),
              border: UnderlineInputBorder(
                borderSide: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.15)),
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.15)),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: scheme.primary, width: 1.2),
              ),
            ),
          ),
        ),
        AnimatedPositioned(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          left: 8,
          top: up ? 6 : 22,
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 220),
            style: TextStyle(
              fontSize: up ? 11 : 14,
              letterSpacing: up ? 2.4 : 1.0,
              fontWeight: FontWeight.w600,
              color: up ? scheme.primary : scheme.onSurfaceVariant,
            ),
            child: Text(widget.label),
          ),
        ),
      ],
    );
  }
}

class _PasswordMinimalField extends StatefulWidget {
  const _PasswordMinimalField({
    required this.label,
    required this.controller,
    required this.obscureText,
    required this.onToggleVisibility,
  });

  final String label;
  final TextEditingController controller;
  final bool obscureText;
  final VoidCallback onToggleVisibility;

  @override
  State<_PasswordMinimalField> createState() => _PasswordMinimalFieldState();
}

class _PasswordMinimalFieldState extends State<_PasswordMinimalField> {
  late final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
    widget.controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hasText = widget.controller.text.isNotEmpty;
    final up = _focus.hasFocus || hasText;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: const BoxDecoration(
            color: Color(0xFF2A2A2A),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(2),
              topRight: Radius.circular(2),
            ),
          ),
          child: TextField(
            controller: widget.controller,
            focusNode: _focus,
            obscureText: widget.obscureText,
            textInputAction: TextInputAction.done,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: scheme.onSurface,
                ),
            cursorColor: scheme.primary,
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.fromLTRB(8, 22, 40, 12),
              border: UnderlineInputBorder(
                borderSide: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.15)),
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.15)),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: scheme.primary, width: 1.2),
              ),
            ),
          ),
        ),
        AnimatedPositioned(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          left: 8,
          top: up ? 6 : 22,
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 220),
            style: TextStyle(
              fontSize: up ? 11 : 14,
              letterSpacing: up ? 2.4 : 1.0,
              fontWeight: FontWeight.w600,
              color: up ? scheme.primary : scheme.onSurfaceVariant,
            ),
            child: Text(widget.label),
          ),
        ),
        Positioned(
          right: 4,
          top: 18,
          child: IconButton(
            onPressed: widget.onToggleVisibility,
            icon: Icon(
              widget.obscureText ? Icons.visibility_outlined : Icons.visibility_off_outlined,
              size: 20,
              color: scheme.onSurfaceVariant,
            ),
            tooltip: widget.obscureText ? 'Show password' : 'Hide password',
          ),
        ),
      ],
    );
  }
}

class _GoldGradientCta extends StatelessWidget {
  const _GoldGradientCta({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        gradient: LinearGradient(
          colors: [scheme.primary, scheme.primaryContainer],
        ),
        boxShadow: [
          BoxShadow(
            color: scheme.primary.withValues(alpha: 0.15),
            blurRadius: 30,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(4),
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Center(
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      letterSpacing: 2.8,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF0E0E0E),
                    ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
