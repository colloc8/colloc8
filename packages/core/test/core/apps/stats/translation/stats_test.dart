/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/stats/translation/stats.dart';  
import 'package:mockito/mockito.dart';  

class MockTranslationArabic extends Mock implements TranslationArabic {}  
class MockTranslationBengali extends Mock implements TranslationBengali {}  
class MockTranslationEnglish extends Mock implements TranslationEnglish {}  
class MockTranslationFrench extends Mock implements TranslationFrench {}  
class MockTranslationHindi extends Mock implements TranslationHindi {}  
class MockTranslationMandarin extends Mock implements TranslationMandarin {}  
class MockTranslationPortuguese extends Mock implements TranslationPortuguese {}  
class MockTranslationRussian extends Mock implements TranslationRussian {}  
class MockTranslationSpanish extends Mock implements TranslationSpanish {}  
class MockTranslationUrdu extends Mock implements TranslationUrdu {}  

void main() {  
  group('stats/translation/stats', () {  
    test('languagesStatsRegistry is initialized with core entries', () {  
      /// Verifies the registry starts with the expected core keys.  
      expect(languagesStatsRegistry.containsKey('arabic'), isTrue);  
      expect(languagesStatsRegistry.containsKey('bengali'), isTrue);  
      expect(languagesStatsRegistry.containsKey('english'), isTrue);  
      expect(languagesStatsRegistry.containsKey('french'), isTrue);  
      expect(languagesStatsRegistry.containsKey('hindi'), isTrue);  
      expect(languagesStatsRegistry.containsKey('mandarin'), isTrue);  
      expect(languagesStatsRegistry.containsKey('portuguese'), isTrue);  
      expect(languagesStatsRegistry.containsKey('russian'), isTrue);  
      expect(languagesStatsRegistry.containsKey('spanish'), isTrue);  
      expect(languagesStatsRegistry.containsKey('urdu'), isTrue);  
    });  

    test('registerLanguages merges new entries into languagesStatsRegistry', () {  
      /// Verifies that calling registerLanguages adds new keys.  
      final before = languagesStatsRegistry.length;  
      registerLanguages({  
        'test_language': MockTranslationArabic(),  
      });  
      expect(languagesStatsRegistry.length, before + 1);  
      expect(languagesStatsRegistry.containsKey('test_language'), isTrue);  
    });  

    test('getLanguage returns a Translation object when invoked', () {  
      /// Verifies that a registered language produces a valid Translation object.  
      final translation = getLanguage('arabic');  
      expect(translation, isA<TranslationArabic>());  
    });  
  });  
}
