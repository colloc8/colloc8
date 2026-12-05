/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/ai/translation/translation_english.dart';  

void main() {  
  group('TranslationEnglish', () {  
    test('english map contains expected keys and values', () {  
      /// Verifies the english map has the correct structure and content.  
      expect(TranslationEnglish.english, isMap);  
      expect(TranslationEnglish.english['type'], equals('translation'));  
      expect(TranslationEnglish.english['machine_name'], equals('english'));  
      expect(TranslationEnglish.english['ai'], isMap);  
      expect(TranslationEnglish.english['ai']['menu_item'], equals('Ai'));  
      expect(TranslationEnglish.english['ai']['title'], equals('Ai'));  
    });  
  });  
}
