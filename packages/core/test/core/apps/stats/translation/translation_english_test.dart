/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/stats/translation/translation_english.dart';
import 'package:core/apps/stats/translation/translation_english.dart';  
import 'package:core/core/apps/stats/translation/translation_english.dart';

void main() {  
  group('TranslationEnglish', () {  
    test('english map contains expected keys and values', () {  
      /// Verifies that the english map has the correct structure and content.  
      expect(TranslationEnglish.english, isA<Map<String, dynamic>>());  
      expect(TranslationEnglish.english['type'], 'translation');  
      expect(TranslationEnglish.english['machine_name'], 'english');  
      expect(TranslationEnglish.english['terms'], isA<Map<String, String>>());  
      expect(TranslationEnglish.english['terms']['menu_item'], 'Terms');  
      expect(TranslationEnglish.english['terms']['title'], 'Terms');  
    });  
  });  
}
