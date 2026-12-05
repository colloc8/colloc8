/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/ai/translation/translation_arabic.dart';  

void main() {  
  group('TranslationArabic', () {  
    test('arabic map contains expected keys and values', () {  
      /// Verifies that the arabic map has the correct structure and content.  
      expect(TranslationArabic.arabic, isA<Map<String, dynamic>>());  
      expect(TranslationArabic.arabic['type'], 'translation');  
      expect(TranslationArabic.arabic['machine_name'], 'arabic');  
      expect(TranslationArabic.arabic['ai'], isA<Map<String, String>>());  
      expect(TranslationArabic.arabic['ai']['menu_item'], 'الذكاء الاصطناعي');  
      expect(TranslationArabic.arabic['ai']['title'], 'الذكاء الاصطناعي');  
    });  
  });  
}
