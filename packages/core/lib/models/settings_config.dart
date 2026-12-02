/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:core/core/apps/ai/ai_settings.dart';
import 'package:core/core/apps/user/user_settings.dart';

final Map<String, Map<String, dynamic>> _registeredSettings = {
  'ai': AISettings.ai,
  'user': UserSettings.user,
};

void registerSettingsConfig(Map<String, Map<String, dynamic>> settingsMap) {
  _registeredSettings.addAll(settingsMap);
}

Map<String, dynamic> get buildSettingsConfig {
  final Map<String, dynamic> globalMerged = {};
  final Map<String, dynamic> localMerged = {};
  final Map<String, dynamic> syncMerged = {};

  _registeredSettings.forEach((key, settings) {
    final String machineName = (settings['machine_name'] as String?) ?? key;

    if (settings['global'] is Map<String, dynamic>) {
      globalMerged[machineName] = settings['global'];
    }
    if (settings['local'] is Map<String, dynamic>) {
      localMerged[machineName] = settings['local'];
    }
    if (settings['sync'] is Map<String, dynamic>) {
      syncMerged[machineName] = settings['sync'];
    }
  });

  return {'global': globalMerged, 'local': localMerged, 'sync': syncMerged};
}
