/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/home/translation/translation_portuguese.dart';
import 'package:core/apps/home/translation/translation_portuguese.dart';  
import 'package:core/core/apps/home/translation/translation_portuguese.dart';

void main() {  
  group('TranslationPortuguese', () {  
    test('portuguese map contains expected keys and values', () {  
      /// Verifies the Portuguese translation map includes the correct keys and values.  
      final portugueseMap = TranslationPortuguese.portuguese;  
      expect(portugueseMap.containsKey("type"), isTrue);  
      expect(portugueseMap["type"], equals("translation"));  
      expect(portugueseMap.containsKey("machine_name"), isTrue);  
      expect(portugueseMap["machine_name"], equals("portuguese"));  
      expect(portugueseMap.containsKey("home"), isTrue);  
      final homeTranslation = portugueseMap["home"] as Map<String, dynamic>;  
      expect(homeTranslation.containsKey("menu_item"), isTrue);  
      expect(homeTranslation["menu_item"], equals("Início"));  
      expect(homeTranslation.containsKey("title"), isTrue);  
      expect(homeTranslation["title"], equals("Início"));  
    });  
  });  
}
