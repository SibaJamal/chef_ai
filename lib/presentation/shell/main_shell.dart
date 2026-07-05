import 'package:chef_ai/presentation/navigation/chef_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: const ChefBottomNavigationBar(),
    );
  }
}
