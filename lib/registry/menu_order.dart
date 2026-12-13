/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the 
 * root of this project in the file: license.md
 */

// lib/registry/menu_order.dart (app-level)
import 'package:core/registry/menu_order.dart' show setMenuOrder;

void registerMenuOrder() {
  setMenuOrder([
    'home',
    'browser',
    'calendar',
    'documents',
    'email',
    'news',
    'notes',
    'podcasts',
    'qr',
    'support',
    'weather',
    'ai',
    'sync',
    'user',
    'login',
    'terms',
  ]);
}
