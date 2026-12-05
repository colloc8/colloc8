/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/sync/translation/translation_bengali.dart';  

void main() {  
  group('TranslationBengali', () {  
    test('bengali map contains expected keys and values', () {  
      /// Verifies that the bengali map has the correct structure and values.  
      expect(TranslationBengali.bengali, isA<Map<String, dynamic>>());  
      expect(TranslationBengali.bengali['type'], 'translation');  
      expect(TranslationBengali.bengali['machine_name'], 'bengali');  
      expect(TranslationBengali.bengali['sync'], isA<Map<String, String>>());  
      expect(TranslationBengali.bengali['sync']['menu_item'], 'সিঙ্ক');  
      expect(TranslationBengali.bengali['sync']['title'], 'সিঙ্ক');  
    });  
  });  
}
