// lib/widgets/section_header.dart
// Reusable section header with title + "See all" action.
//
// Usage:
//   SectionHeader(
//     title: 'Trending Now',
//     onSeeAll: () => Navigator.pushNamed(context, AppRoutes.search),
//   )
//
// To hide the "See all" button, simply omit onSeeAll:
//   SectionHeader(title: 'Popular Brand')

import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/styles.dart';

class SectionHeader extends StatelessWidget {
  final String title;

  /// Called when the user taps "See all".
  /// If null, the button is hidden entirely.
  final VoidCallback? onSeeAll;

  /// Label for the trailing action. Defaults to 'See all'.
  final String actionLabel;

  const SectionHeader({
    super.key,
    required this.title,
    this.onSeeAll,
    this.actionLabel = 'See all',
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppStyles.heading3.copyWith(fontSize: 18)),
          if (onSeeAll != null)
            GestureDetector(
              onTap: onSeeAll,
              child: Text(
                actionLabel,
                style: AppStyles.bodySmall.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
