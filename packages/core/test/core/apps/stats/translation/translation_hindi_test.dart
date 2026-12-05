/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/stats/translation/translation_hindi.dart';  

void main() {  
  group('TranslationHindi', () {  
    test('hindi map contains expected keys and values', () {  
      /// Verifies that the hindi map has the correct structure and content.  
      expect(TranslationHindi.hindi, isMap);  
      expect(TranslationHindi.hindi['type'], equals('translation'));  
      expect(TranslationHindi.hindi['machine_name'], equals('hindi'));  
      expect(TranslationHindi.hindi['terms'], isMap);  
      expect(TranslationHindi.hindi['terms']['menu_item'], equals('शर्तें'));  
      expect(TranslationHindi.hindi['terms']['title'], equals('शर्तें'));  
    });  
  });  
}
