/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:core/core/apps/ai/ai_settings.dart';
import 'package:core/core/apps/user/user_settings.dart';

final Map<String, Map<String, dynamic>> _buildSettings = {
  // Core
  'ai': AISettings.ai,
  'user': UserSettings.user,
};

void registerSettingsConfig(Map<String, Map<String, dynamic>> configs) {
  _buildSettings.addAll(configs);
}

Map<String, Map<String, dynamic>> get buildSettingsGlobal => {
  for (final item in _buildSettings.values)
    item['machine_name'] as String: {'settings': item['global']},
};

Map<String, Map<String, dynamic>> get buildSettingsLocal => {
  for (final item in _buildSettings.values)
    item['machine_name'] as String: {'settings': item['local']},
};

Map<String, Map<String, dynamic>> get buildSettingsSync => {
  for (final item in _buildSettings.values)
    item['machine_name'] as String: {'settings': item['sync']},
};
