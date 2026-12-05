/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/ai/translation/translation_urdu.dart';  

void main() {  
  group('TranslationUrdu', () {  
    test('urdu map contains expected keys and values', () {  
      /// Verifies that the urdu map has the correct structure and values.  
      expect(TranslationUrdu.urdu, isA<Map<String, dynamic>>());  
      expect(TranslationUrdu.urdu['type'], 'translation');  
      expect(TranslationUrdu.urdu['machine_name'], 'urdu');  
      expect(TranslationUrdu.urdu['ai'], isA<Map<String, String>>());  
      expect(TranslationUrdu.urdu['ai']['menu_item'], 'مصنوعی ذہانت');  
      expect(TranslationUrdu.urdu['ai']['title'], 'مصنوعی ذہانت');  
    });  
  });  
}
