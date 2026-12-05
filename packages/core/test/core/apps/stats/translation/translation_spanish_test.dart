/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/stats/translation/translation_spanish.dart';  

void main() {  
  group('TranslationSpanish', () {  
    test('spanish map contains expected keys and values', () {  
      /// Verifies that the spanish map has the correct structure and content.  
      expect(TranslationSpanish.spanish, isA<Map<String, dynamic>>());  
      expect(TranslationSpanish.spanish['type'], 'translation');  
      expect(TranslationSpanish.spanish['machine_name'], 'spanish');  
      expect(TranslationSpanish.spanish['terms'], isA<Map<String, String>>());  
      expect(TranslationSpanish.spanish['terms']['menu_item'], 'Términos');  
      expect(TranslationSpanish.spanish['terms']['title'], 'Términos');  
    });  
  });  
}
