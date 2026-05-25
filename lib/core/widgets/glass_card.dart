import 'dart:ui';
import 'package:flutter/material.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final double blur;
  final double opacity;
  final Color? color;
  final Color? borderColor;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final List<BoxShadow>? shadow;

  const GlassCard({
    Key? key,
    required this.child,
    this.blur = 20.0,
    this.opacity = 0.4,
    this.color,
    this.borderColor,
    this.borderRadius = 16.0,
    this.padding = const EdgeInsets.all(16.0),
    this.margin,
    this.onTap,
    this.shadow,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    // Choose appropriate backdrop color depending on mode
    final defaultBgColor = isDark 
        ? const Color(0xFF222A3D) // surface-container-high
        : const Color(0xFFFFFFFF);
        
    final effectiveColor = (color ?? defaultBgColor).withOpacity(
      isDark ? opacity : (opacity * 0.8),
    );

    final defaultBorderColor = isDark 
        ? Colors.white.withOpacity(0.1) 
        : Colors.black.withOpacity(0.08);

    Widget cardContent = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: effectiveColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: borderColor ?? defaultBorderColor,
          width: 1.0,
        ),
        boxShadow: shadow ?? (isDark 
          ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 16.0,
                offset: const Offset(0, 8),
              )
            ]
          : [
              BoxShadow(
                color: Colors.blue.withOpacity(0.03),
                blurRadius: 24.0,
                offset: const Offset(0, 4),
              )
            ]),
      ),
      child: child,
    );

    // Apply blur only in dark mode or if specifically requested for glass effect
    if (blur > 0) {
      cardContent = ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: cardContent,
        ),
      );
    }

    if (margin != null) {
      cardContent = Padding(
        padding: margin!,
        child: cardContent,
      );
    }

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(borderRadius),
        splashColor: Theme.of(context).primaryColor.withOpacity(0.1),
        highlightColor: Theme.of(context).primaryColor.withOpacity(0.05),
        child: cardContent,
      );
    }

    return cardContent;
  }
}
