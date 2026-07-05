import 'package:flutter/material.dart';

import 'chef_colors.dart';

/// Soft forest-green-tinted shadows from Stitch elevation guidance.
abstract final class ChefShadows {
  static List<BoxShadow> card = [
    BoxShadow(
      color: ChefColors.primary.withValues(alpha: 0.06),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> elevated = [
    BoxShadow(
      color: ChefColors.primary.withValues(alpha: 0.1),
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> navBar = [
    BoxShadow(
      color: ChefColors.primary.withValues(alpha: 0.05),
      blurRadius: 6,
      offset: const Offset(0, -4),
    ),
  ];

  static List<BoxShadow> button = [
    BoxShadow(
      color: ChefColors.primaryContainer.withValues(alpha: 0.3),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];
}
