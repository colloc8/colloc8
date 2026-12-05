/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/home/translation/translation_hindi.dart';  

void main() {  
  group('TranslationHindi', () {  
    test('hindi map contains expected keys and values', () {  
      /// Verifies the hindi map has the correct structure and content.  
      expect(TranslationHindi.hindi.containsKey("type"), isTrue);  
      expect(TranslationHindi.hindi["type"], equals("translation"));  
      expect(TranslationHindi.hindi.containsKey("machine_name"), isTrue);  
      expect(TranslationHindi.hindi["machine_name"], equals("hindi"));  
      expect(TranslationHindi.hindi.containsKey("home"), isTrue);  
      expect(TranslationHindi.hindi["home"] is Map<String, dynamic>, isTrue);  
      final home = TranslationHindi.hindi["home"] as Map<String, dynamic>;  
      expect(home.containsKey("menu_item"), isTrue);  
      expect(home["menu_item"], equals("होम"));  
      expect(home.containsKey("title"), isTrue);  
      expect(home["title"], equals("होम"));  
    });  
  });  
}
