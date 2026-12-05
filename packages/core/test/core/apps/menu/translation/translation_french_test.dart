/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/menu/translation/translation_french.dart';
import 'package:core/apps/menu/translation/translation_french.dart';  
import 'package:core/core/apps/menu/translation/translation_french.dart';

void main() {  
  group('TranslationFrench', () {  
    test('french map contains expected keys and values', () {  
      /// Verifies the french translation map includes the correct keys and values.  
      expect(TranslationFrench.french, isMap);  
      expect(TranslationFrench.french['type'], equals('translation'));  
      expect(TranslationFrench.french['machine_name'], equals('french'));  
      expect(TranslationFrench.french['menu'], isMap);  
      expect(TranslationFrench.french['menu']['main_menu'], isMap);  
      expect(TranslationFrench.french['menu']['main_menu']['title'], equals('Menu principal'));  
    });  
  });  
}
