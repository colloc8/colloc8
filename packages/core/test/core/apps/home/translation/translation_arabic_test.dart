/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/home/translation/translation_arabic.dart';
import 'package:core/apps/home/translation/translation_arabic.dart';  
import 'package:core/core/apps/home/translation/translation_arabic.dart';

void main() {  
  group('TranslationArabic', () {  
    test('arabic map contains expected keys and values', () {  
      /// Verifies the arabic map has the expected structure and content.  
      expect(TranslationArabic.arabic['type'], 'translation');  
      expect(TranslationArabic.arabic['machine_name'], 'arabic');  
      expect(TranslationArabic.arabic['home']['menu_item'], 'الرئيسية');  
      expect(TranslationArabic.arabic['home']['title'], 'الرئيسية');  
    });  
  });  
}
