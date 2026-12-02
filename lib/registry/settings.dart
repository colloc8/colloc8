/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:core/registry/settings.dart';

import 'package:client/apps/notes/settings/notes.dart';

void registerClientSettings() {
  registerSettings({'notes': (context) => const Notes()});
}
