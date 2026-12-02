import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class Monogram extends StatelessWidget {
  const Monogram({super.key, required this.name, this.size = 44, this.onDark = false});

  final String name;
  final double size;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final t = name.trim();
    final initial = t.isEmpty || t == '-' ? '?' : t[0].toUpperCase();
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: onDark ? Colors.white : AppColors.accent,
        shape: BoxShape.circle,
      ),
      child: Text(
        initial,
        style: TextStyle(
          color: onDark ? AppColors.accent : Colors.white,
          fontSize: size * .42,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.text),
    );
  }
}

class HeaderBand extends StatelessWidget {
  const HeaderBand({super.key, required this.child, this.bottomPadding = 36});

  final Widget child;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(24, top + 24, 24, bottomPadding),
      decoration: const BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: child,
    );
  }
}
