import 'package:flutter/material.dart';

import '../../routing/app_router.dart';

/// 17 Forgot Password — Stitch HTML (solid surfaces; no backdrop blur for Windows).
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      body: Stack(
        children: [
          // Silk-style ambient (radial only — no blur filter).
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -0.85),
                  radius: 1.15,
                  colors: [
                    const Color(0xFFD4AF37).withValues(alpha: 0.05),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.sizeOf(context).height * 0.22,
            left: -80,
            right: -80,
            height: 320,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      scheme.primary.withValues(alpha: 0.06),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),

          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final w = (constraints.maxWidth - 48).clamp(0.0, 448.0);
                return Align(
                  alignment: Alignment.topCenter,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 96, 24, 32),
                    child: SizedBox(
                      width: w,
                      child: Column(
                        children: [
                          Icon(
                            Icons.lock_reset,
                            size: 44,
                            color: scheme.primary,
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'FORGOT PASSWORD',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w300,
                                  letterSpacing: 2.0,
                                  color: scheme.onSurface,
                                ),
                          ),
                          const SizedBox(height: 14),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 280),
                            child: Text(
                              'Enter your email to receive a reset link for your gallery access.',
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                    height: 1.55,
                                    fontSize: 14,
                                  ),
                            ),
                          ),
                          const SizedBox(height: 36),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'EMAIL ADDRESS',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    letterSpacing: 2.4,
                                    fontWeight: FontWeight.w600,
                                    color: scheme.primary,
                                    fontSize: 11,
                                  ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.done,
                            style: const TextStyle(
                              color: Color(0xFF1A1A1A),
                              fontSize: 16,
                            ),
                            cursorColor: scheme.primary,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              hintText: 'name@example.com',
                              hintStyle: TextStyle(
                                color: scheme.onSurfaceVariant.withValues(alpha: 0.5),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 16,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4),
                                borderSide: BorderSide(color: scheme.primary, width: 1.2),
                              ),
                            ),
                          ),
                          const SizedBox(height: 28),
                          _GoldSendButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Reset link sent (demo).'),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 28),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pushReplacementNamed(AppRoutes.login);
                            },
                            style: TextButton.styleFrom(
                              foregroundColor: scheme.onSurfaceVariant,
                            ),
                            child: Text(
                              'RETURN TO SIGN IN',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    letterSpacing: 2.4,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 11,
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

          // Fixed header — solid translucency (no BackdropFilter).
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: SafeArea(
              bottom: false,
              child: Container(
                height: 64,
                color: const Color(0xFF131313).withValues(alpha: 0.92),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: Icon(Icons.arrow_back, color: scheme.primary),
                      tooltip: 'Back',
                    ),
                    Expanded(
                      child: Text(
                        'ATELIER',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              letterSpacing: 3.2,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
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

class _GoldSendButton extends StatelessWidget {
  const _GoldSendButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF2CA50), Color(0xFFD4AF37)],
        ),
        boxShadow: [
          BoxShadow(
            color: scheme.primary.withValues(alpha: 0.12),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(4),
          onTap: onPressed,
          child: SizedBox(
            height: 56,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'SEND RESET LINK',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        letterSpacing: 2.4,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF0E0E0E),
                        fontSize: 13,
                      ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward, size: 18, color: Color(0xFF0E0E0E)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
