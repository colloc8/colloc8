/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/sync/translation/translation_portuguese.dart';  

void main() {  
  group('TranslationPortuguese', () {  
    test('portuguese map contains expected keys and values', () {  
      /// Verifies the Portuguese translation map contains the expected keys and values.  
      expect(TranslationPortuguese.portuguese, isMap);  
      expect(TranslationPortuguese.portuguese['type'], equals('translation'));  
      expect(TranslationPortuguese.portuguese['machine_name'], equals('portuguese'));  
      expect(TranslationPortuguese.portuguese['sync'], isMap);  
      expect(TranslationPortuguese.portuguese['sync']['menu_item'], equals('Sincronização'));  
      expect(TranslationPortuguese.portuguese['sync']['title'], equals('Sincronização'));  
    });  
  });  
}
