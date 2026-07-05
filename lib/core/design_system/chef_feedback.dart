import 'package:flutter/material.dart';

import 'chef_design_system.dart';

void showChefErrorSnackBar(BuildContext context, {String? message}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message ?? ChefDesignSystem.errorSnackMessage),
      ),
    );
}
