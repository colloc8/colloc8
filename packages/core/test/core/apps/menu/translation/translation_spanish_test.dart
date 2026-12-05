/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/menu/translation/translation_spanish.dart';
import 'package:core/apps/menu/translation/translation_spanish.dart';  
import 'package:core/core/apps/menu/translation/translation_spanish.dart';

void main() {  
  group('TranslationSpanish', () {  
    test('spanish map contains expected keys and values', () {  
      /// Verifies that the spanish map has the correct structure and content.  
      expect(TranslationSpanish.spanish, isMap);  
      expect(TranslationSpanish.spanish['type'], equals('translation'));  
      expect(TranslationSpanish.spanish['machine_name'], equals('spanish'));  
      expect(TranslationSpanish.spanish['menu'], isMap);  
      expect(TranslationSpanish.spanish['menu']['main_menu'], isMap);  
      expect(TranslationSpanish.spanish['menu']['main_menu']['title'], equals('Menú principal'));  
    });  
  });  
}
