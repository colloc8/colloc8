/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/sync/translation/translation_french.dart';  

void main() {  
  group('TranslationFrench', () {  
    test('french map contains expected keys and values', () {  
      /// Verifies that the french map has the correct structure and content.  
      expect(TranslationFrench.french, isA<Map<String, dynamic>>());  
      expect(TranslationFrench.french['type'], equals('translation'));  
      expect(TranslationFrench.french['machine_name'], equals('french'));  
      expect(TranslationFrench.french['sync'], isA<Map<String, String>>());  
      expect(TranslationFrench.french['sync']['menu_item'], equals('Synchro'));  
      expect(TranslationFrench.french['sync']['title'], equals('Synchro'));  
    });  
  });  
}
