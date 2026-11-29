/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:material_ui/material_ui.dart';

import '../core/apps/user/settings/language.dart';
import '../core/apps/user/settings/directories.dart';
import '../core/apps/user/settings/developer.dart';
import '../core/apps/user/settings/id.dart';

final Map<String, WidgetBuilder> settings = {
  'language': (context) => const Language(),
  'directories': (context) => const Directories(),
  'developer': (context) => const Developer(),
  'id': (context) => const Id(),
};

void registerSettings(Map<String, WidgetBuilder> items) {
  settings.addAll(items);
}
