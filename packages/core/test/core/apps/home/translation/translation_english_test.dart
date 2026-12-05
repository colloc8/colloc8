/*  
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/home/translation/translation_english.dart';
import 'package:core/apps/home/translation/translation_english.dart';  
import 'package:core/core/apps/home/translation/translation_english.dart';

void main() {  
  group('TranslationEnglish', () {  
    test('english map contains expected keys and values', () {  
      /// Verifies that the english map has the correct structure and content.  
      expect(TranslationEnglish.english, isMap);  
      expect(TranslationEnglish.english['type'], equals('translation'));  
      expect(TranslationEnglish.english['machine_name'], equals('english'));  
      expect(TranslationEnglish.english['home'], isMap);  
      expect(TranslationEnglish.english['home']['menu_item'], equals('Home'));  
      expect(TranslationEnglish.english['home']['title'], equals('Home'));  
    });  
  });  
}
