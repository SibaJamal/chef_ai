import 'dart:ui';

import 'package:chef_ai/core/design_system/chef_design_system.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

enum ChefNavTab { planner, todaysPlan, recipes }

ChefNavTab chefNavTabFromLocation(String location) {
  if (location.startsWith('/recipes')) return ChefNavTab.recipes;
  if (location.startsWith('/daily-plan') || location.startsWith('/loading')) {
    return ChefNavTab.todaysPlan;
  }
  return ChefNavTab.planner;
}

class ChefBottomNavigationBar extends StatelessWidget {
  const ChefBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final currentTab = chefNavTabFromLocation(location);

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(ChefRadii.xl)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: BoxDecoration(
            color: ChefColors.surfaceContainer.withValues(alpha: 0.95),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(ChefRadii.xl)),
            boxShadow: ChefShadows.navBar,
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: ChefSpacing.xs,
                vertical: ChefSpacing.sm,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _NavItem(
                    icon: Icons.event_note,
                    label: 'Planner',
                    selected: currentTab == ChefNavTab.planner,
                    onTap: () => context.go('/planner'),
                  ),
                  _NavItem(
                    icon: Icons.calendar_today,
                    label: "Today's plan",
                    selected: currentTab == ChefNavTab.todaysPlan,
                    onTap: () => context.go('/daily-plan'),
                  ),
                  _NavItem(
                    icon: Icons.restaurant_menu,
                    label: 'Recipes',
                    selected: currentTab == ChefNavTab.recipes,
                    onTap: () => context.go('/recipes'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    if (selected) {
      return Material(
        color: ChefColors.primaryContainer,
        borderRadius: ChefRadii.pill,
        child: InkWell(
          onTap: onTap,
          borderRadius: ChefRadii.pill,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: ChefSpacing.sm, vertical: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: ChefColors.onPrimaryContainer, size: 22),
                const SizedBox(height: 2),
                Text(
                  label,
                  style: ChefTypography.labelMd.copyWith(
                    fontSize: 10,
                    color: ChefColors.onPrimaryContainer,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return InkWell(
      onTap: onTap,
      borderRadius: ChefRadii.mdBorder,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: ChefSpacing.xs, vertical: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: ChefColors.onSurfaceVariant, size: 22),
            const SizedBox(height: 2),
            Text(
              label,
              style: ChefTypography.labelMd.copyWith(fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}
