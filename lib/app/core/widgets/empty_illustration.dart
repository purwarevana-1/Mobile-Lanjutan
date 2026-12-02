import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class EmptyIllustration extends StatelessWidget {
  const EmptyIllustration({super.key, this.size = 136});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Belum ada aktivitas',
      child: Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(color: AppColors.tile, shape: BoxShape.circle),
        child: Center(
          child: Container(
            width: size * .62,
            height: size * .62,
            decoration: const BoxDecoration(color: AppColors.accentSoft, shape: BoxShape.circle),
            child: Icon(Icons.inbox_outlined, size: size * .3, color: AppColors.accent),
          ),
        ),
      ),
    );
  }
}
