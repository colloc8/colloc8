/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/menu/translation/translation_mandarin.dart';
import 'package:core/apps/menu/translation/translation_mandarin.dart';  
import 'package:core/core/apps/menu/translation/translation_mandarin.dart';

void main() {  
  group('TranslationMandarin', () {  
    test('mandarin map contains expected keys and values', () {  
      /// Verifies that the mandarin map has the correct structure and content.  
      expect(TranslationMandarin.mandarin, isMap);  
      expect(TranslationMandarin.mandarin['type'], equals('translation'));  
      expect(TranslationMandarin.mandarin['machine_name'], equals('mandarin'));  
      expect(TranslationMandarin.mandarin['menu'], isMap);  
      expect(TranslationMandarin.mandarin['menu']['main_menu'], isMap);  
      expect(TranslationMandarin.mandarin['menu']['main_menu']['title'], equals('主菜单'));  
    });  
  });  
}
