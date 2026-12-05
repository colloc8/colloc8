/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/terms/translation/translation_arabic.dart';  

void main() {  
  group('TranslationArabic', () {  
    test('arabic map contains expected keys and values', () {  
      /// Verifies that the arabic map has the correct structure and content.  
      expect(TranslationArabic.arabic, isMap);  
      expect(TranslationArabic.arabic['type'], equals('translation'));  
      expect(TranslationArabic.arabic['machine_name'], equals('arabic'));  
      expect(TranslationArabic.arabic['terms'], isMap);  
      expect(TranslationArabic.arabic['terms']['menu_item'], equals('الشروط'));  
      expect(TranslationArabic.arabic['terms']['title'], equals('الشروط'));  
    });  
  });  
}
