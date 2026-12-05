/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:flutter_test/flutter_test.dart';
import 'package:core/registry/translations.dart';
import 'package:mockito/mockito.dart';

class MockLanguageRegistry {
  final Map<String, Map<String, dynamic>> _registry = {};

  void register(String key, Map<String, dynamic> values) {
    _registry[key] = values;
  }

  Map<String, Map<String, dynamic>> get registry => _registry;
}

void main() {
  group('registry/translations', () {
    late List<Map<String, Map<String, dynamic>>> registries;
    late MockLanguageRegistry mockAIRegistry;
    late MockLanguageRegistry mockHomeRegistry;
    late MockLanguageRegistry mockMenuRegistry;
    late MockLanguageRegistry mockSyncRegistry;
    late MockLanguageRegistry mockTermsRegistry;
    late MockLanguageRegistry mockUserRegistry;

    setUp(() {
      registries = [];
      mockAIRegistry = MockLanguageRegistry();
      mockHomeRegistry = MockLanguageRegistry();
      mockMenuRegistry = MockLanguageRegistry();
      mockSyncRegistry = MockLanguageRegistry();
      mockTermsRegistry = MockLanguageRegistry();
      mockUserRegistry = MockLanguageRegistry();

      registries.addAll([
        mockAIRegistry.registry,
        mockHomeRegistry.registry,
        mockMenuRegistry.registry,
        mockSyncRegistry.registry,
        mockTermsRegistry.registry,
        mockUserRegistry.registry,
      ]);
    });

    test('registerLanguages merges new entries into registries', () {
      /// Verifies that calling registerLanguages adds new keys.
      final before = registries.length;
      registerLanguages([
        {'test_item': {'en': 'Test Item'}},
      ]);
      expect(registries.length, before + 1);
      expect(registries.any((r) => r.containsKey('test_item')), isTrue);
    });

    test('buildLanguages returns a merged map of all registries', () {
      /// Verifies that buildLanguages combines entries from all registries.
      mockAIRegistry.register('ai', {'en': 'AI'});
      mockHomeRegistry.register('home', {'en': 'Home'});
      mockMenuRegistry.register('menu', {'en': 'Menu'});
      mockSyncRegistry.register('sync', {'en': 'Sync'});
      mockTermsRegistry.register('terms', {'en': 'Terms'});
      mockUserRegistry.register('user', {'en': 'User'});

      final buildLanguages = get buildLanguages;

      expect(buildLanguages.containsKey('ai'), isTrue);
      expect(buildLanguages['ai']!['en'], equals('AI'));
      expect(buildLanguages.containsKey('home'), isTrue);
      expect(buildLanguages['home']!['en'], equals('Home'));
      expect(buildLanguages.containsKey('menu'), isTrue);
      expect(buildLanguages['menu']!['en'], equals('Menu'));
      expect(buildLanguages.containsKey('sync'), isTrue);
      expect(buildLanguages['sync']!['en'], equals('Sync'));
      expect(buildLanguages.containsKey('terms'), isTrue);
      expect(buildLanguages['terms']!['en'], equals('Terms'));
      expect(buildLanguages.containsKey('user'), isTrue);
      expect(buildLanguages['user']!['en'], equals('User'));
    });
  });
}
