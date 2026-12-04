/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:material_ui/material_ui.dart';

// Custom
import '../../registry/app.dart';
import '../../registry/menu.dart';

import '../../registry/menu_order.dart' show menuOrder;

class AppMenu extends StatelessWidget {
  const AppMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final labels = context.labels;
    return Drawer(
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(child: Text(labels['menu']['main_menu']['title'] ?? "")),
          ...menuOrder
              .where((key) => menuRegistry.containsKey(key))
              .map((key) => menuRegistry[key]!(labels)),
        ],
      ),
    );
  }
}
