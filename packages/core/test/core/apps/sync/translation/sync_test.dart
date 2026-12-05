/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/sync/translation/sync.dart';  
import 'package:mockito/mockito.dart';  

void main() {  
  group('sync/translation/sync', () {  
    test('languagesSyncRegistry is initialized with core entries', () {  
      /// Verifies the registry starts with the expected core keys.  
      expect(languagesSyncRegistry.containsKey('arabic'), isTrue);  
      expect(languagesSyncRegistry.containsKey('bengali'), isTrue);  
      expect(languagesSyncRegistry.containsKey('english'), isTrue);  
      expect(languagesSyncRegistry.containsKey('french'), isTrue);  
      expect(languagesSyncRegistry.containsKey('hindi'), isTrue);  
      expect(languagesSyncRegistry.containsKey('mandarin'), isTrue);  
      expect(languagesSyncRegistry.containsKey('portuguese'), isTrue);  
      expect(languagesSyncRegistry.containsKey('russian'), isTrue);  
      expect(languagesSyncRegistry.containsKey('spanish'), isTrue);  
      expect(languagesSyncRegistry.containsKey('urdu'), isTrue);  
    });  

    test('registerLanguages merges new entries into languagesSyncRegistry', () {  
      /// Verifies that calling registerLanguages adds new keys.  
      final before = languagesSyncRegistry.length;  
      registerLanguages({  
        'test_language': TranslationArabic.arabic,  
      });  
      expect(languagesSyncRegistry.length, before + 1);  
      expect(languagesSyncRegistry.containsKey('test_language'), isTrue);  
    });  

    test('TranslationBuilder returns a Map when invoked', () {  
      /// Verifies that a registered builder produces a valid Map.  
      final builder = languagesSyncRegistry['arabic']!;  
      final translation = builder();  
      expect(translation, isA<Map<String, dynamic>>());  
    });  
  });  
}
