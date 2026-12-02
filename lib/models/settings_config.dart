/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:core/models/settings_config.dart';

import 'package:client/apps/notes/notes_settings.dart';
import 'package:client/apps/qr/qr_settings.dart';
import 'package:client/apps/support/support_settings.dart';

void registerClientSettingsConfig() {
  registerSettingsConfig({
    'notes': NotesSettings.notes,
    'support': SupportSettings.support,
    'qr': QrSettings.qr,
  });
}
