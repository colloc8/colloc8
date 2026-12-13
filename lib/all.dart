/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the 
 * root of this project in the file: license.md
 */

import './registry/menus.dart';
import './registry/menu_order.dart';
import './registry/routes.dart';
import './registry/permissions.dart';
import './registry/settings_config.dart';
import './registry/translation.dart';

void registerAllConfiguration() {
  registerAllSettings();
  registerAllPermissions();
  registerAllLanguages();
  registerAllMenus();
  registerMenuOrder();
  registerAllRoutes();
}
