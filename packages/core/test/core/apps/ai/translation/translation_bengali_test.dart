/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/ai/translation/translation_bengali.dart';  

void main() {  
  group('TranslationBengali', () {  
    test('bengali map contains expected keys and values', () {  
      /// Verifies that the bengali map has the correct structure and content.  
      expect(TranslationBengali.bengali, isA<Map<String, dynamic>>());  
      expect(TranslationBengali.bengali['type'], 'translation');  
      expect(TranslationBengali.bengali['machine_name'], 'bengali');  
      expect(TranslationBengali.bengali['ai'], isA<Map<String, String>>());  
      expect(TranslationBengali.bengali['ai']['menu_item'], 'কৃত্রিম বুদ্ধিমত্তা');  
      expect(TranslationBengali.bengali['ai']['title'], 'কৃত্রিম বুদ্ধিমত্তা');  
    });  
  });  
}
