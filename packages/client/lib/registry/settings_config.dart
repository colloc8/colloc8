/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:core/models/settings.dart';

import '../apps/notes/notes_settings.dart';
import '../apps/qr/qr_settings.dart';
import '../apps/support/support_settings.dart';
import '../apps/weather/weather_settings.dart';

void registerClientSettings() {
  registerSettingsConfig({
    'notes': NotesSettings.notes,
    'qr': QrSettings.qr,
    'support': SupportSettings.support,
    'weather': WeatherSettings.weather,
  });
}
