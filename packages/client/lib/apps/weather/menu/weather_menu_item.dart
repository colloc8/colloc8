/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the 
 * root of this project in the file: license.md
 */

import 'package:material_ui/material_ui.dart';

// Custom
import 'package:core/layout/widgets/app_menu_item.dart';

class WeatherMenuItem extends StatelessWidget {
  final Map<String, dynamic> labels;
  const WeatherMenuItem({super.key, required this.labels});

  @override
  Widget build(BuildContext context) {
    return AppMenuItem(
      permissionKey: 'weather',
      icon: Icons.qr_code_scanner_outlined,
      title: labels['weather']['menu_item'] ?? "",
      routeName: '/weather',
    );
  }
}
