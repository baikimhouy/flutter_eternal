// lib/widgets/brand_chip.dart
// A single tappable brand pill — icon + label, horizontally laid out.
//
// Basic usage:
//   BrandChip(label: 'CeraVe')
//
// With a custom icon:
//   BrandChip(label: 'Laneige', icon: Icons.water_drop_outlined)
//
// With a tap handler:
//   BrandChip(
//     label: 'The Ordinary',
//     onTap: () => Navigator.pushNamed(context, '/brand/the-ordinary'),
//   )
//
// Rendering a scrollable row of chips (typical home-screen usage):
//
//   SizedBox(
//     height: 72,
//     child: ListView(
//       scrollDirection: Axis.horizontal,
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       children: [
//         'CeraVe', 'Cetaphil', 'The Ordinary', 'Laneige', 'Innisfree',
//       ].map((b) => BrandChip(label: b)).toList(),
//     ),
//   )

import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/styles.dart';

class BrandChip extends StatelessWidget {
  final String label;

  /// Icon shown to the left of the label. Defaults to [Icons.spa_outlined].
  final IconData icon;

  /// Optional tap callback. When null the chip is non-interactive.
  final VoidCallback? onTap;

  const BrandChip({
    super.key,
    required this.label,
    this.icon = Icons.spa_outlined,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColors.accent, size: 18),
            const SizedBox(width: 6),
            Text(
              label,
              style: AppStyles.bodySmall.copyWith(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
