/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:material_ui/material_ui.dart';

import '../core/apps/ai/app/ai.dart';
import '../core/apps/home/app/home.dart';
import '../core/apps/sync/app/sync.dart';
import '../core/apps/terms/app/terms.dart';
import '../core/apps/user/app/user.dart';

// Single source of truth for MaterialApp routes
final Map<String, WidgetBuilder> appRoutes = {
  '/': (context) => const Home(),
  '/ai': (context) => const Ai(),
  '/sync': (context) => const Sync(),
  '/terms': (context) => const Terms(),
  '/user': (context) => const User(),
};

void registerRoutes(Map<String, WidgetBuilder> routes) {
  appRoutes.addAll(routes);
}
