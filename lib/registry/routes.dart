/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:core/models/routes.dart' as core_routes;
import 'package:client/apps/notes/notes_route.dart';

final List<Map<String, dynamic>> buildRoutes = [
  NotesRoute.route,
  ...core_routes.buildRoutes,
];
