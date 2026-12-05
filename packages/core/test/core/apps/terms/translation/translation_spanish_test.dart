/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/terms/translation/translation_spanish.dart';  

void main() {  
  group('TranslationSpanish', () {  
    test('spanish map contains expected keys and values', () {  
      /// Verifies the spanish map contains the expected keys and values.  
      expect(TranslationSpanish.spanish, isMap);  
      expect(TranslationSpanish.spanish['type'], equals('translation'));  
      expect(TranslationSpanish.spanish['machine_name'], equals('spanish'));  
      expect(TranslationSpanish.spanish['terms'], isMap);  
      expect(TranslationSpanish.spanish['terms']['menu_item'], equals('Términos'));  
      expect(TranslationSpanish.spanish['terms']['title'], equals('Términos'));  
    });  
  });  
}
