/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import '../core/apps/user/user_route.dart';

final List<Map<String, dynamic>> _registeredApiRoutes = [
  UserRoute.route,
];

void registerApiRoutes(List<Map<String, dynamic>> routes) {
  for (final route in routes) {
    if (!_registeredApiRoutes.contains(route)) {
      _registeredApiRoutes.add(route);
    }
  }
}

List<Map<String, dynamic>> get buildRoutes =>
    List.unmodifiable(_registeredApiRoutes);
