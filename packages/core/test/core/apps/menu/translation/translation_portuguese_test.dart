/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/menu/translation/translation_portuguese.dart';
import 'package:core/apps/menu/translation/translation_portuguese.dart';  
import 'package:core/core/apps/menu/translation/translation_portuguese.dart';

void main() {  
  group('TranslationPortuguese', () {  
    test('portuguese map contains expected keys and values', () {  
      /// Verifies that the portuguese map has the correct structure and content.  
      expect(TranslationPortuguese.portuguese, isMap);  
      expect(TranslationPortuguese.portuguese['type'], equals('translation'));  
      expect(TranslationPortuguese.portuguese['machine_name'], equals('portuguese'));  
      expect(TranslationPortuguese.portuguese['menu'], isMap);  
      expect(TranslationPortuguese.portuguese['menu']['main_menu'], isMap);  
      expect(TranslationPortuguese.portuguese['menu']['main_menu']['title'], equals('Menu principal'));  
    });  
  });  
}
