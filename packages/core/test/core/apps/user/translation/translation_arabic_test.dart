/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/translation/translation_arabic.dart';
import 'package:core/apps/user/translation/translation_arabic.dart';  
import 'package:core/core/apps/user/translation/translation_arabic.dart';

void main() {  
  group('TranslationArabic', () {  
    test('arabic map contains expected keys', () {  
      /// Verifies that the arabic map contains the expected keys.  
      expect(TranslationArabic.arabic.containsKey('type'), isTrue);  
      expect(TranslationArabic.arabic.containsKey('machine_name'), isTrue);  
      expect(TranslationArabic.arabic.containsKey('user'), isTrue);  
    });  

    test('arabic user map contains expected keys', () {  
      /// Verifies that the arabic user map contains the expected keys.  
      final userMap = TranslationArabic.arabic['user'] as Map<String, dynamic>;  
      expect(userMap.containsKey('menu_item'), isTrue);  
      expect(userMap.containsKey('title'), isTrue);  
      expect(userMap.containsKey('notifications'), isTrue);  
      expect(userMap.containsKey('privacy'), isTrue);  
      expect(userMap.containsKey('directories'), isTrue);  
      expect(userMap.containsKey('developer'), isTrue);  
      expect(userMap.containsKey('id'), isTrue);  
      expect(userMap.containsKey('language'), isTrue);  
      expect(userMap.containsKey('app_configuration'), isTrue);  
    });  

    test('arabic directories map contains expected keys', () {  
      /// Verifies that the arabic directories map contains the expected keys.  
      final directoriesMap = TranslationArabic.arabic['user']['directories'] as Map<String, dynamic>;  
      expect(directoriesMap.containsKey('documents'), isTrue);  
      expect(directoriesMap.containsKey('music'), isTrue);  
      expect(directoriesMap.containsKey('pictures'), isTrue);  
      expect(directoriesMap.containsKey('videos'), isTrue);  
      expect(directoriesMap.containsKey('notes'), isTrue);  
      expect(directoriesMap.containsKey('directory_help_text'), isTrue);  
    });  

    test('arabic developer map contains expected keys', () {  
      /// Verifies that the arabic developer map contains the expected keys.  
      final developerMap = TranslationArabic.arabic['user']['developer'] as Map<String, dynamic>;  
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

    test('arabic id map contains expected keys', () {  
      /// Verifies that the arabic id map contains the expected keys.  
      final idMap = TranslationArabic.arabic['user']['id'] as Map<String, dynamic>;  
      expect(idMap.containsKey('title'), isTrue);  
      expect(idMap.containsKey('id'), isTrue);  
      expect(idMap.containsKey('profile'), isTrue);  
    });  

    test('arabic language map contains expected keys', () {  
      /// Verifies that the arabic language map contains the expected keys.  
      final languageMap = TranslationArabic.arabic['user']['language'] as Map<String, dynamic>;  
      expect(languageMap.containsKey('title'), isTrue);  
    });  

    test('arabic app_configuration key exists', () {  
      /// Verifies that the arabic app_configuration key exists.  
      expect(TranslationArabic.arabic['user'].containsKey('app_configuration'), isTrue);  
    });  
  });  
}
