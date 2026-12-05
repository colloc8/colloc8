/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/home/translation/translation_bengali.dart';
import 'package:core/apps/home/translation/translation_bengali.dart';  
import 'package:core/core/apps/home/translation/translation_bengali.dart';

void main() {  
  group('TranslationBengali', () {  
    test('bengali map contains expected keys and values', () {  
      /// Verifies the bengali map has the correct structure and content.  
      expect(TranslationBengali.bengali, isMap);  
      expect(TranslationBengali.bengali['type'], equals('translation'));  
      expect(TranslationBengali.bengali['machine_name'], equals('bengali'));  
      expect(TranslationBengali.bengali['home'], isMap);  
      expect(TranslationBengali.bengali['home']['menu_item'], equals('হোম'));  
      expect(TranslationBengali.bengali['home']['title'], equals('হোম'));  
    });  
  });  
}
