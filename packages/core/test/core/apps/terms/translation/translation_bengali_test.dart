/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/terms/translation/translation_bengali.dart';  

void main() {  
  group('TranslationBengali', () {  
    test('bengali map contains expected keys and values', () {  
      /// Verifies that the bengali map has the correct structure and content.  
      expect(TranslationBengali.bengali, isMap);  
      expect(TranslationBengali.bengali['type'], equals('translation'));  
      expect(TranslationBengali.bengali['machine_name'], equals('bengali'));  
      expect(TranslationBengali.bengali['terms'], isMap);  
      expect(TranslationBengali.bengali['terms']['menu_item'], equals('শর্তাবলী'));  
      expect(TranslationBengali.bengali['terms']['title'], equals('শর্তাবলী'));  
    });  
  });  
}
