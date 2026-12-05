/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/translation/translation_bengali.dart';  

void main() {  
  group('TranslationBengali', () {  
    test('bengali map contains expected keys', () {  
      /// Verifies that the bengali map contains the expected keys.  
      expect(TranslationBengali.bengali.containsKey('type'), isTrue);  
      expect(TranslationBengali.bengali.containsKey('machine_name'), isTrue);  
      expect(TranslationBengali.bengali.containsKey('user'), isTrue);  
    });  

    test('bengali map contains expected user keys', () {  
      /// Verifies that the bengali map contains the expected user keys.  
      final userMap = TranslationBengali.bengali['user'] as Map<String, dynamic>;  
      expect(userMap.containsKey('menu_item'), isTrue);  
      expect(userMap.containsKey('title'), isTrue);  
      expect(userMap.containsKey('notifications'), isTrue);  
      expect(userMap.containsKey('privacy'), isTrue);  
      expect(userMap.containsKey('directories'), isTrue);  
    });  

    test('bengali map contains expected directories keys', () {  
      /// Verifies that the bengali map contains the expected directories keys.  
      final directoriesMap = TranslationBengali.bengali['user']['directories'] as Map<String, dynamic>;  
      expect(directoriesMap.containsKey('documents'), isTrue);  
      expect(directoriesMap.containsKey('music'), isTrue);  
      expect(directoriesMap.containsKey('pictures'), isTrue);  
      expect(directoriesMap.containsKey('videos'), isTrue);  
      expect(directoriesMap.containsKey('notes'), isTrue);  
      expect(directoriesMap.containsKey('directory_help_text'), isTrue);  
    });  

    test('bengali map contains expected developer keys', () {  
      /// Verifies that the bengali map contains the expected developer keys.  
      final developerMap = TranslationBengali.bengali['user']['developer'] as Map<String, dynamic>;  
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

    test('bengali map contains expected id keys', () {  
      /// Verifies that the bengali map contains the expected id keys.  
      final idMap = TranslationBengali.bengali['user']['id'] as Map<String, dynamic>;  
      expect(idMap.containsKey('title'), isTrue);  
      expect(idMap.containsKey('id'), isTrue);  
      expect(idMap.containsKey('profile'), isTrue);  
    });  

    test('bengali map contains expected language key', () {  
      /// Verifies that the bengali map contains the expected language key.  
      expect(TranslationBengali.bengali.containsKey('language'), isTrue);  
    });  

    test('bengali map contains expected app_configuration key', () {  
      /// Verifies that the bengali map contains the expected app_configuration key.  
      expect(TranslationBengali.bengali.containsKey('app_configuration'), isTrue);  
    });  
  });  
}
