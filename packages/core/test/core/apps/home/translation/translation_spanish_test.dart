/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/home/translation/translation_spanish.dart';
import 'package:core/apps/home/translation/translation_spanish.dart';  
import 'package:core/core/apps/home/translation/translation_spanish.dart';

void main() {  
  group('TranslationSpanish', () {  
    test('spanish map contains expected keys and values', () {  
      /// Verifies that the spanish map contains the expected keys and values.  
      expect(TranslationSpanish.spanish, isA<Map<String, dynamic>>());  
      expect(TranslationSpanish.spanish['type'], 'translation');  
      expect(TranslationSpanish.spanish['machine_name'], 'spanish');  
      expect(TranslationSpanish.spanish['home'], isA<Map<String, dynamic>>());  
      expect(TranslationSpanish.spanish['home']['menu_item'], 'Inicio');  
      expect(TranslationSpanish.spanish['home']['title'], 'Inicio');  
    });  
  });  
}
