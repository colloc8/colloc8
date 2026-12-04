/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:core/core/apps/ai/translation/ai.dart';
import 'package:core/core/apps/home/translation/home.dart';
import 'package:core/core/apps/menu/translation/menu.dart';
import 'package:core/core/apps/sync/translation/sync.dart';
import 'package:core/core/apps/terms/translation/terms.dart';
import 'package:core/core/apps/user/translation/user.dart';

final List<Map<String, Map<String, dynamic>>> _registeredLanguages = [
  languagesMenuRegistry,
  languagesAIRegistry,
  languagesHomeRegistry,
  languagesSyncRegistry,
  languagesTermsRegistry,
  languagesUserRegistry,
];

void registerLanguages(List<Map<String, Map<String, dynamic>>> registries) {
  _registeredLanguages.addAll(registries);
}

Map<String, Map<String, dynamic>> get buildLanguages {
  final buildLanguagesKeys = _registeredLanguages.expand((r) => r.keys).toSet();
  return {
    for (var key in buildLanguagesKeys)
      key: {for (var registry in _registeredLanguages) ...registry[key] ?? {}},
  };
}
