/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/translation/translation_mandarin.dart';  

void main() {  
  group('TranslationMandarin', () {  
    test('mandarin map contains expected keys', () {  
      /// Verifies the mandarin map includes the expected keys.  
      expect(TranslationMandarin.mandarin.containsKey('type'), isTrue);  
      expect(TranslationMandarin.mandarin.containsKey('machine_name'), isTrue);  
      expect(TranslationMandarin.mandarin.containsKey('user'), isTrue);  
    });  

    test('mandarin map contains expected user keys', () {  
      /// Verifies the mandarin map includes the expected user keys.  
      final user = TranslationMandarin.mandarin['user'] as Map<String, dynamic>;  
      expect(user.containsKey('menu_item'), isTrue);  
      expect(user.containsKey('title'), isTrue);  
      expect(user.containsKey('notifictions'), isTrue);  
      expect(user.containsKey('privacy'), isTrue);  
      expect(user.containsKey('directories'), isTrue);  
    });  

    test('mandarin map contains expected directories keys', () {  
      /// Verifies the mandarin map includes the expected directories keys.  
      final directories = TranslationMandarin.mandarin['user']['directories'] as Map<String, dynamic>;  
      expect(directories.containsKey('documents'), isTrue);  
      expect(directories.containsKey('music'), isTrue);  
      expect(directories.containsKey('pictures'), isTrue);  
      expect(directories.containsKey('videos'), isTrue);  
      expect(directories.containsKey('notes'), isTrue);  
      expect(directories.containsKey('directory_help_text'), isTrue);  
    });  

    test('mandarin map contains expected developer keys', () {  
      /// Verifies the mandarin map includes the expected developer keys.  
      final developer = TranslationMandarin.mandarin['user']['developer'] as Map<String, dynamic>;  
      expect(developer.containsKey('title'), isTrue);  
      expect(developer.containsKey('search_path'), isTrue);  
      expect(developer.containsKey('search_label_text'), isTrue);  
      expect(developer.containsKey('meta_filter'), isTrue);  
      expect(developer.containsKey('meta_filter_type'), isTrue);  
      expect(developer.containsKey('meta_filter_name'), isTrue);  
      expect(developer.containsKey('meta_filter_button'), isTrue);  
      expect(developer.containsKey('config_system_action_load'), isTrue);  
      expect(developer.containsKey('config_system_help_text'), isTrue);  
      expect(developer.containsKey('config_system_button'), isTrue);  
      expect(developer.containsKey('search_results_label'), isTrue);  
      expect(developer.containsKey('search_results_button'), isTrue);  
      expect(developer.containsKey('search_results'), isTrue);  
      expect(developer.containsKey('raw_config'), isTrue);  
    });  

    test('mandarin map contains expected id keys', () {  
      /// Verifies the mandarin map includes the expected id keys.  
      final id = TranslationMandarin.mandarin['user']['id'] as Map<String, dynamic>;  
      expect(id.containsKey('title'), isTrue);  
      expect(id.containsKey('id'), isTrue);  
      expect(id.containsKey('profile'), isTrue);  
    });  

    test('mandarin map contains expected language keys', () {  
      /// Verifies the mandarin map includes the expected language keys.  
      expect(TranslationMandarin.mandarin.containsKey('language'), isTrue);  
    });  

    test('mandarin map contains expected app_configuration key', () {  
      /// Verifies the mandarin map includes the expected app_configuration key.  
      expect(TranslationMandarin.mandarin.containsKey('app_configuration'), isTrue);  
    });  
  });  
}
