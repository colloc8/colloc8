/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/sync/translation/translation_urdu.dart';  

void main() {  
  group('TranslationUrdu', () {  
    test('urdu map contains expected keys and values', () {  
      /// Verifies the urdu map has the correct structure and values.  
      expect(TranslationUrdu.urdu, isA<Map<String, dynamic>>());  
      expect(TranslationUrdu.urdu['type'], equals('translation'));  
      expect(TranslationUrdu.urdu['machine_name'], equals('urdu'));  
      expect(TranslationUrdu.urdu['sync'], isA<Map<String, String>>());  
      expect(TranslationUrdu.urdu['sync']['menu_item'], equals('ہم آہنگی'));  
      expect(TranslationUrdu.urdu['sync']['title'], equals('ہم آہنگی'));  
    });  
  });  
}
