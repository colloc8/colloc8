/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/stats/translation/translation_russian.dart';
import 'package:core/apps/stats/translation/translation_russian.dart';  
import 'package:core/core/apps/stats/translation/translation_russian.dart';

void main() {  
  group('TranslationRussian', () {  
    test('russian map contains expected keys and values', () {  
      /// Verifies that the russian map has the correct structure and content.  
      expect(TranslationRussian.russian, isMap);  
      expect(TranslationRussian.russian['type'], 'translation');  
      expect(TranslationRussian.russian['machine_name'], 'russian');  
      expect(TranslationRussian.russian['terms'], isMap);  
      expect(TranslationRussian.russian['terms']['menu_item'], 'Условия');  
      expect(TranslationRussian.russian['terms']['title'], 'Условия');  
    });  
  });  
}
