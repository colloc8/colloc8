/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/translation/translation_urdu.dart';  

void main() {  
  group('TranslationUrdu', () {  
    test('urdu map contains expected keys', () {  
      /// Verifies the urdu map contains the expected keys.  
      expect(TranslationUrdu.urdu.containsKey("type"), isTrue);  
      expect(TranslationUrdu.urdu.containsKey("machine_name"), isTrue);  
      expect(TranslationUrdu.urdu.containsKey("user"), isTrue);  
    });  

    test('urdu map user contains expected keys', () {  
      /// Verifies the urdu map user contains the expected keys.  
      final userMap = TranslationUrdu.urdu["user"] as Map<String, dynamic>;  
      expect(userMap.containsKey("menu_item"), isTrue);  
      expect(userMap.containsKey("title"), isTrue);  
      expect(userMap.containsKey("notifictions"), isTrue);  
      expect(userMap.containsKey("privacy"), isTrue);  
      expect(userMap.containsKey("directories"), isTrue);  
    });  

    test('urdu map directories contains expected keys', () {  
      /// Verifies the urdu map directories contains the expected keys.  
      final directoriesMap = TranslationUrdu.urdu["user"]["directories"] as Map<String, dynamic>;  
      expect(directoriesMap.containsKey("documents"), isTrue);  
      expect(directoriesMap.containsKey("music"), isTrue);  
      expect(directoriesMap.containsKey("pictures"), isTrue);  
      expect(directoriesMap.containsKey("videos"), isTrue);  
      expect(directoriesMap.containsKey("notes"), isTrue);  
      expect(directoriesMap.containsKey("directory_help_text"), isTrue);  
    });  

    test('urdu map developer contains expected keys', () {  
      /// Verifies the urdu map developer contains the expected keys.  
      final developerMap = TranslationUrdu.urdu["user"]["developer"] as Map<String, dynamic>;  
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

    test('urdu map id contains expected keys', () {  
      /// Verifies the urdu map id contains the expected keys.  
      final idMap = TranslationUrdu.urdu["user"]["id"] as Map<String, dynamic>;  
      expect(idMap.containsKey("title"), isTrue);  
      expect(idMap.containsKey("id"), isTrue);  
      expect(idMap.containsKey("profile"), isTrue);  
    });  

    test('urdu map language contains expected keys', () {  
      /// Verifies the urdu map language contains the expected keys.  
      final languageMap = TranslationUrdu.urdu["user"]["language"] as Map<String, dynamic>;  
      expect(languageMap.containsKey("title"), isTrue);  
    });  

    test('urdu map app_configuration contains expected keys', () {  
      /// Verifies the urdu map app_configuration contains the expected keys.  
      final appConfigurationMap = TranslationUrdu.urdu["user"]["app_configuration"] as Map<String, dynamic>;  
      expect(appConfigurationMap.containsKey("title"), isTrue);  
    });  
  });  
}
