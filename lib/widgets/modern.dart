import 'dart:ui';
import 'package:flutter/material.dart';

/// Paleta editorial TruPet
class TruPetPalette {
  static const Color canvas = Color(0xFFF7F5F0);
  static const Color ink = Color(0xFF181A18);
  static const Color muted = Color(0xFF6B6F6A);
  static const Color forest = Color(0xFF1B4332);
  static const Color sage = Color(0xFFD8E2DC);
  static const Color amber = Color(0xFFC86D3B);
  static const Color cream = Color(0xFFFFFDF9);
}

/// Decoración neumórfica suave (usada en main.dart y auth_screen.dart)
BoxDecoration neu([double radius = 24]) {
  return BoxDecoration(
    color: const Color(0xFFF9F9F9),
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: Colors.white.withValues(alpha: 0.9), width: 1),
    boxShadow: [
      BoxShadow(
        color: Colors.white.withValues(alpha: 0.95),
        offset: const Offset(-5, -5),
        blurRadius: 12,
      ),
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.06),
        offset: const Offset(5, 6),
        blurRadius: 16,
      ),
    ],
  );
}

/// Fondo Gradient Mesh (usado en main.dart y auth_screen.dart)
class Mesh extends StatelessWidget {
  const Mesh({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(child: ColoredBox(color: TruPetPalette.canvas)),
        Positioned(
          top: -120,
          right: -90,
          child: Container(
            width: 340,
            height: 340,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  TruPetPalette.sage.withValues(alpha: 0.85),
                  TruPetPalette.canvas.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 260,
          left: -130,
          child: Container(
            width: 320,
            height: 320,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  TruPetPalette.amber.withValues(alpha: 0.14),
                  TruPetPalette.canvas.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Tarjeta Bento (usada en main.dart y auth_screen.dart)
class Bento extends StatelessWidget {
  final double? height;
  final List<Color> colors;
  final Widget child;
  final VoidCallback? onTap;
  final double radius;

  const Bento({
    super.key,
    this.height,
    required this.colors,
    required this.child,
    this.onTap,
    this.radius = 28,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );

    if (onTap == null) return card;
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(radius),
      child: InkWell(
        borderRadius: BorderRadius.circular(radius),
        onTap: onTap,
        child: card,
      ),
    );
  }
}

/// Superficie Glassmorphism (usada en main.dart y auth_screen.dart)
class Glass extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;

  const Glass({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.borderRadius = 24,
  });

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      padding: padding,
      borderRadius: borderRadius,
      child: child,
    );
  }
}

/// Superficie Glassmorphism detallada (usada en bento_showcase.dart)
class GlassSurface extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Color tint;

  const GlassSurface({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = 24,
    this.tint = const Color(0xB8FFFFFF),
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: tint,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.72),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}