/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/translation/translation_spanish.dart';
import 'package:core/apps/user/translation/translation_spanish.dart';  
import 'package:core/core/apps/user/translation/translation_spanish.dart';

void main() {  
  group('TranslationSpanish', () {  
    test('spanish map contains expected keys', () {  
      /// Verifies the spanish map contains the expected keys.  
      expect(TranslationSpanish.spanish.containsKey("type"), isTrue);  
      expect(TranslationSpanish.spanish.containsKey("machine_name"), isTrue);  
      expect(TranslationSpanish.spanish.containsKey("user"), isTrue);  
    });  

    test('spanish user menu_item key has correct value', () {  
      /// Verifies the spanish user menu_item key has the correct value.  
      final menuItem = TranslationSpanish.spanish["user"]!;  
      expect(menuItem["menu_item"], "Ajustes");  
    });  

    test('spanish user title key has correct value', () {  
      /// Verifies the spanish user title key has the correct value.  
      final title = TranslationSpanish.spanish["user"]!;  
      expect(title["title"], "Ajustes");  
    });  

    test('spanish user notifictions key has correct value', () {  
      /// Verifies the spanish user notifictions key has the correct value.  
      final notifictions = TranslationSpanish.spanish["user"]!;  
      expect(notifictions["notifictions"], "Notificaciones");  
    });  

    test('spanish user privacy key has correct value', () {  
      /// Verifies the spanish user privacy key has the correct value.  
      final privacy = TranslationSpanish.spanish["user"]!;  
      expect(privacy["privacy"], "Configuración de privacidad");  
    });  

    test('spanish user directories map contains expected keys', () {  
      /// Verifies the spanish user directories map contains the expected keys.  
      final directories = TranslationSpanish.spanish["user"]!["directories"];  
      expect(directories.containsKey("documents"), isTrue);  
      expect(directories.containsKey("music"), isTrue);  
      expect(directories.containsKey("pictures"), isTrue);  
      expect(directories.containsKey("videos"), isTrue);  
      expect(directories.containsKey("notes"), isTrue);  
      expect(directories.containsKey("directory_help_text"), isTrue);  
    });  

    test('spanish user developer map contains expected keys', () {  
      /// Verifies the spanish user developer map contains the expected keys.  
      final developer = TranslationSpanish.spanish["user"]!["developer"];  
      expect(developer.containsKey("title"), isTrue);  
      expect(developer.containsKey("search_path"), isTrue);  
      expect(developer.containsKey("search_label_text"), isTrue);  
      expect(developer.containsKey("meta_filter"), isTrue);  
      expect(developer.containsKey("meta_filter_type"), isTrue);  
      expect(developer.containsKey("meta_filter_name"), isTrue);  
      expect(developer.containsKey("meta_filter_button"), isTrue);  
      expect(developer.containsKey("config_system_action_load"), isTrue);  
      expect(developer.containsKey("config_system_help_text"), isTrue);  
      expect(developer.containsKey("config_system_button"), isTrue);  
      expect(developer.containsKey("search_results_label"), isTrue);  
      expect(developer.containsKey("search_results_button"), isTrue);  
      expect(developer.containsKey("search_results"), isTrue);  
      expect(developer.containsKey("raw_config"), isTrue);  
    });  

    test('spanish user id map contains expected keys', () {  
      /// Verifies the spanish user id map contains the expected keys.  
      final id = TranslationSpanish.spanish["user"]!["id"];  
      expect(id.containsKey("title"), isTrue);  
      expect(id.containsKey("id"), isTrue);  
      expect(id.containsKey("profile"), isTrue);  
    });  

    test('spanish user language map contains expected keys', () {  
      /// Verifies the spanish user language map contains the expected keys.  
      final language = TranslationSpanish.spanish["user"]!["language"];  
      expect(language.containsKey("title"), isTrue);  
    });  

    test('spanish app_configuration key has correct value', () {  
      /// Verifies the spanish app_configuration key has the correct value.  
      expect(TranslationSpanish.spanish["app_configuration"], "Configuración de la aplicación");  
    });  
  });  
}
