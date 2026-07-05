import 'package:chef_ai/core/design_system/chef_design_system.dart';
import 'package:flutter/material.dart';

class ChefAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ChefAppBar({
    super.key,
    this.showBack = false,
    this.title = 'ChefAI',
    this.onBack,
    this.avatarUrl,
  });

  final bool showBack;
  final String title;
  final VoidCallback? onBack;
  final String? avatarUrl;


  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      shadowColor: ChefColors.primary.withValues(alpha: 0.1),
      title: Row(
        children: [
          if (showBack) ...[
            IconButton(
              onPressed: onBack ?? () => Navigator.of(context).maybePop(),
              icon: const Icon(Icons.arrow_back),
              style: IconButton.styleFrom(
                backgroundColor: ChefColors.surfaceContainerHigh,
              ),
            ),
            const SizedBox(width: ChefSpacing.xs),
          ] else ...[
            const Icon(Icons.restaurant_menu, color: ChefColors.primary, size: 28),
            const SizedBox(width: ChefSpacing.xs),
          ],
          Text(
            title,
            style: ChefTypography.headlineMd.copyWith(color: ChefColors.primary),
          ),
        ],
      ),
    );
  }
}
