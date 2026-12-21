import 'package:flutter/material.dart';

/// Shared visual primitives for lesson screens.
class MeowUiTokens {
  const MeowUiTokens._();

  static const double levelCardRadius = 24;
  static const double levelCardPadding = 18;
  static const double lessonCardRadius = 20;
  static const double lessonCardPadding = 16;
  static const double cardSpacing = 12;
  static const Color neutralBorder = Color(0x1F808080);
}

class MeowCard extends StatelessWidget {
  const MeowCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(MeowUiTokens.lessonCardPadding),
    this.radius = MeowUiTokens.lessonCardRadius,
    this.margin = EdgeInsets.zero,
    this.backgroundColor,
    this.borderColor = MeowUiTokens.neutralBorder,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final EdgeInsetsGeometry margin;
  final Color? backgroundColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor),
      ),
      child: child,
    );
  }
}

class MeowSectionHeading extends StatelessWidget {
  const MeowSectionHeading({
    super.key,
    required this.title,
    this.subtitle,
  });

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.2,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(
            subtitle!,
            style: TextStyle(
              fontSize: 13,
              height: 1.4,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}

class MeowProgressIndicator extends StatelessWidget {
  const MeowProgressIndicator({
    super.key,
    required this.value,
    this.color = const Color(0xFFB9A7E8),
    this.backgroundColor = const Color(0x1FB9A7E8),
    this.minHeight = 8,
    this.borderRadius = 20,
  });

  final double value;
  final Color color;
  final Color backgroundColor;
  final double minHeight;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: LinearProgressIndicator(
        value: value.clamp(0.0, 1.0).toDouble(),
        minHeight: minHeight,
        backgroundColor: backgroundColor,
        valueColor: AlwaysStoppedAnimation<Color>(color),
      ),
    );
  }
}
