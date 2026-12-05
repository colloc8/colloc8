/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/ai/translation/translation_russian.dart';  

void main() {  
  group('TranslationRussian', () {  
    test('russian map contains expected keys and values', () {  
      /// Verifies that the russian map has the correct structure and content.  
      expect(TranslationRussian.russian, isA<Map<String, dynamic>>());  
      expect(TranslationRussian.russian['type'], 'translation');  
      expect(TranslationRussian.russian['machine_name'], 'russian');  
      expect(TranslationRussian.russian['ai'], isA<Map<String, String>>());  
      expect(TranslationRussian.russian['ai']['menu_item'], 'ИИ');  
      expect(TranslationRussian.russian['ai']['title'], 'ИИ');  
    });  
  });  
}
