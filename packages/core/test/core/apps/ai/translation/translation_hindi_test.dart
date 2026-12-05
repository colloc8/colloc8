/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md   
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/ai/translation/translation_hindi.dart';  

void main() {  
  group('TranslationHindi', () {  
    test('hindi map contains expected keys and values', () {  
      /// Verifies the hindi map has the correct structure and content.  
      expect(TranslationHindi.hindi, isMap);  
      expect(TranslationHindi.hindi['type'], equals('translation'));  
      expect(TranslationHindi.hindi['machine_name'], equals('hindi'));  
      expect(TranslationHindi.hindi['ai'], isMap);  
      expect(TranslationHindi.hindi['ai']['menu_item'], equals('कृत्रिम बुद्धिमत्ता'));  
      expect(TranslationHindi.hindi['ai']['title'], equals('कृत्रिम बुद्धिमत्ता'));  
    });  
  });  
}
