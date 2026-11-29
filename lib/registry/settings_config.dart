/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:core/registry/settings_config.dart'; // adjust filename if needed

import 'apps/notes/notes_settings.dart';
import 'apps/qr/qr_settings.dart';
import 'apps/support/support_settings.dart';

void registerClientSettingsConfig() {
  registerSettingsConfig({
    'notes': NotesSettings.notes,
    'support': SupportSettings.support,
    'qr': QrSettings.qr,
  });
}
