/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/menu/translation/translation_russian.dart';
import 'package:core/apps/menu/translation/translation_russian.dart';  
import 'package:core/core/apps/menu/translation/translation_russian.dart';

void main() {  
  group('TranslationRussian', () {  
    test('russian map contains expected keys and values', () {  
      /// Verifies the russian translation map has the correct structure.  
      expect(TranslationRussian.russian, isA<Map<String, dynamic>>());  
      expect(TranslationRussian.russian['type'], equals('translation'));  
      expect(TranslationRussian.russian['machine_name'], equals('russian'));  
      expect(TranslationRussian.russian['menu'], isA<Map<String, dynamic>>());  
      expect(TranslationRussian.russian['menu']['main_menu'], isA<Map<String, dynamic>>());  
      expect(TranslationRussian.russian['menu']['main_menu']['title'], equals('Главное меню'));  
    });  
  });  
}
