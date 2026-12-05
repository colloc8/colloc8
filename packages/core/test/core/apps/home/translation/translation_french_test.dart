/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/home/translation/translation_french.dart';  

void main() {  
  group('TranslationFrench', () {  
    test('french map contains expected keys and values', () {  
      /// Verifies the french map contains the expected keys and values.  
      expect(TranslationFrench.french.containsKey("type"), isTrue);  
      expect(TranslationFrench.french["type"], equals("translation"));  
      expect(TranslationFrench.french.containsKey("machine_name"), isTrue);  
      expect(TranslationFrench.french["machine_name"], equals("french"));  
      expect(TranslationFrench.french.containsKey("home"), isTrue);  
      expect(TranslationFrench.french["home"] is Map<String, dynamic>, isTrue);  
      expect((TranslationFrench.french["home"] as Map<String, dynamic>).containsKey("menu_item"), isTrue);  
      expect((TranslationFrench.french["home"] as Map<String, dynamic>)["menu_item"], equals("Accueil"));  
      expect((TranslationFrench.french["home"] as Map<String, dynamic>).containsKey("title"), isTrue);  
      expect((TranslationFrench.french["home"] as Map<String, dynamic>)["title"], equals("Accueil"));  
    });  
  });  
}
