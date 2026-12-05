/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/translation/translation_hindi.dart';  

void main() {  
  group('TranslationHindi', () {  
    test('hindi map contains expected keys', () {  
      /// Verifies that the hindi map contains the expected keys.  
      expect(TranslationHindi.hindi.containsKey('type'), isTrue);  
      expect(TranslationHindi.hindi.containsKey('machine_name'), isTrue);  
      expect(TranslationHindi.hindi.containsKey('user'), isTrue);  
    });  

    test('hindi user map contains expected keys', () {  
      /// Verifies that the hindi user map contains the expected keys.  
      final userMap = TranslationHindi.hindi['user'] as Map<String, dynamic>;  
      expect(userMap.containsKey('menu_item'), isTrue);  
      expect(userMap.containsKey('title'), isTrue);  
      expect(userMap.containsKey('notifications'), isTrue);  
      expect(userMap.containsKey('privacy'), isTrue);  
      expect(userMap.containsKey('directories'), isTrue);  
    });  

    test('hindi directories map contains expected keys', () {  
      /// Verifies that the hindi directories map contains the expected keys.  
      final directoriesMap = TranslationHindi.hindi['user']['directories'] as Map<String, dynamic>;  
      expect(directoriesMap.containsKey('documents'), isTrue);  
      expect(directoriesMap.containsKey('music'), isTrue);  
      expect(directoriesMap.containsKey('pictures'), isTrue);  
      expect(directoriesMap.containsKey('videos'), isTrue);  
      expect(directoriesMap.containsKey('notes'), isTrue);  
      expect(directoriesMap.containsKey('directory_help_text'), isTrue);  
    });  

    test('hindi developer map contains expected keys', () {  
      /// Verifies that the hindi developer map contains the expected keys.  
      final developerMap = TranslationHindi.hindi['user']['developer'] as Map<String, dynamic>;  
      expect(developerMap.containsKey('title'), isTrue);  
      expect(developerMap.containsKey('search_path'), isTrue);  
      expect(developerMap.containsKey('search_label_text'), isTrue);  
      expect(developerMap.containsKey('meta_filter'), isTrue);  
      expect(developerMap.containsKey('meta_filter_type'), isTrue);  
      expect(developerMap.containsKey('meta_filter_name'), isTrue);  
      expect(developerMap.containsKey('meta_filter_button'), isTrue);  
      expect(developerMap.containsKey('config_system_action_load'), isTrue);  
      expect(developerMap.containsKey('config_system_help_text'), isTrue);  
      expect(developerMap.containsKey('config_system_button'), isTrue);  
      expect(developerMap.containsKey('search_results_label'), isTrue);  
      expect(developerMap.containsKey('search_results_button'), isTrue);  
      expect(developerMap.containsKey('search_results'), isTrue);  
      expect(developerMap.containsKey('raw_config'), isTrue);  
    });  

    test('hindi id map contains expected keys', () {  
      /// Verifies that the hindi id map contains the expected keys.  
      final idMap = TranslationHindi.hindi['user']['id'] as Map<String, dynamic>;  
      expect(idMap.containsKey('title'), isTrue);  
      expect(idMap.containsKey('id'), isTrue);  
      expect(idMap.containsKey('profile'), isTrue);  
    });  

    test('hindi language map contains expected keys', () {  
      /// Verifies that the hindi language map contains the expected keys.  
      final languageMap = TranslationHindi.hindi['user']['language'] as Map<String, dynamic>;  
      expect(languageMap.containsKey('title'), isTrue);  
    });  

    test('hindi app_configuration key exists', () {  
      /// Verifies that the hindi app_configuration key exists.  
      expect(TranslationHindi.hindi.containsKey('app_configuration'), isTrue);  
    });  
  });  
}
