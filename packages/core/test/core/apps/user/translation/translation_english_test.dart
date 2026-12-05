/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/translation/translation_english.dart';
import 'package:core/apps/user/translation/translation_english.dart';  
import 'package:core/core/apps/user/translation/translation_english.dart';

void main() {  
  group('TranslationEnglish', () {  
    test('english map contains expected keys', () {  
      /// Verifies that the english map contains the expected keys.  
      expect(TranslationEnglish.english.containsKey("type"), isTrue);  
      expect(TranslationEnglish.english.containsKey("machine_name"), isTrue);  
      expect(TranslationEnglish.english.containsKey("user"), isTrue);  
    });  

    test('user map contains expected keys', () {  
      /// Verifies that the user map within english contains the expected keys.  
      final userMap = TranslationEnglish.english["user"] as Map<String, dynamic>;  
      expect(userMap.containsKey("menu_item"), isTrue);  
      expect(userMap.containsKey("title"), isTrue);  
      expect(userMap.containsKey("notifications"), isTrue);  
      expect(userMap.containsKey("privacy"), isTrue);  
      expect(userMap.containsKey("directories"), isTrue);  
    });  

    test('developer map contains expected keys', () {  
      /// Verifies that the developer map within user contains the expected keys.  
      final developerMap = TranslationEnglish.english["user"]["developer"] as Map<String, dynamic>;  
      expect(developerMap.containsKey("title"), isTrue);  
      expect(developerMap.containsKey("search_path"), isTrue);  
      expect(developerMap.containsKey("search_label_text"), isTrue);  
      expect(developerMap.containsKey("meta_filter"), isTrue);  
      expect(developerMap.containsKey("meta_filter_type"), isTrue);  
      expect(developerMap.containsKey("meta_filter_name"), isTrue);  
      expect(developerMap.containsKey("meta_filter_button"), isTrue);  
      expect(developerMap.containsKey("config_system_action_load"), isTrue);  
      expect(developerMap.containsKey("config_system_help_text"), isTrue);  
      expect(developerMap.containsKey("config_system_button"), isTrue);  
      expect(developerMap.containsKey("search_results_label"), isTrue);  
      expect(developerMap.containsKey("search_results_button"), isTrue);  
      expect(developerMap.containsKey("search_results"), isTrue);  
      expect(developerMap.containsKey("raw_config"), isTrue);  
    });  

    test('id map contains expected keys', () {  
      /// Verifies that the id map within user contains the expected keys.  
      final idMap = TranslationEnglish.english["user"]["id"] as Map<String, dynamic>;  
      expect(idMap.containsKey("title"), isTrue);  
      expect(idMap.containsKey("id"), isTrue);  
      expect(idMap.containsKey("profile"), isTrue);  
    });  

    test('language map contains expected keys', () {  
      /// Verifies that the language map within user contains the expected keys.  
      final languageMap = TranslationEnglish.english["user"]["language"] as Map<String, dynamic>;  
      expect(languageMap.containsKey("title"), isTrue);  
    });  

    test('app_configuration key exists', () {  
      /// Verifies that the app_configuration key exists within user.  
      expect(TranslationEnglish.english["user"].containsKey("app_configuration"), isTrue);  
    });  
  });  
}
