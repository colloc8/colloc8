/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:core/registry/menu_order.dart' show setMenuOrder;

//import 'package:corp/registry/menu_order.dart';
//import 'package:addons/registry/menu_order.dart';
//import 'flags.dart';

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
