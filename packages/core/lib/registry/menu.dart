/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */
import 'package:flutter/widgets.dart';

// Core
import '../core/apps/ai/menu/ai_menu_item.dart';
import '../core/apps/home/menu/home_menu_item.dart';
import '../core/apps/sync/menu/sync_menu_item.dart';
import '../core/apps/user/menu/login_menu_item.dart';
import '../core/apps/user/menu/user_menu_item.dart';
import '../core/apps/terms/menu/terms_menu_item.dart';

typedef MenuBuilder = Widget Function(Map<String, dynamic> labels);

final Map<String, MenuBuilder> menuRegistry = {
  'home': (labels) => HomeMenuItem(labels: labels),
  'ai': (labels) => AiMenuItem(labels: labels),
  'sync': (labels) => SyncMenuItem(labels: labels),
  'user': (labels) => UserMenuItem(labels: labels),
  'login': (labels) => LoginMenuItem(labels: labels),
  'terms': (labels) => TermsMenuItem(labels: labels),
};

void registerMenus(Map<String, MenuBuilder> items) {
  menuRegistry.addAll(items);
}
