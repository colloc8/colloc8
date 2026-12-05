/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/translation/translation_russian.dart';
import 'package:core/apps/user/translation/translation_russian.dart';  
import 'package:core/core/apps/user/translation/translation_russian.dart';

void main() {  
  group('TranslationRussian', () {  
    test('russian map contains expected keys', () {  
      /// Verifies that the russian map contains the expected keys.  
      expect(TranslationRussian.russian.containsKey("type"), isTrue);  
      expect(TranslationRussian.russian.containsKey("machine_name"), isTrue);  
      expect(TranslationRussian.russian.containsKey("user"), isTrue);  
    });  

    test('russian user menu_item key has correct value', () {  
      /// Verifies that the user menu_item key has the correct value.  
      final menuItem = TranslationRussian.russian["user"]["menu_item"];  
      expect(menuItem, "Настройки");  
    });  

    test('russian user title key has correct value', () {  
      /// Verifies that the user title key has the correct value.  
      final title = TranslationRussian.russian["user"]["title"];  
      expect(title, "Настройки");  
    });  

    test('russian user notifictions key has correct value', () {  
      /// Verifies that the user notifictions key has the correct value.  
      final notifictions = TranslationRussian.russian["user"]["notifictions"];  
      expect(notifictions, "Уведомления");  
    });  

    test('russian user privacy key has correct value', () {  
      /// Verifies that the user privacy key has the correct value.  
      final privacy = TranslationRussian.russian["user"]["privacy"];  
      expect(privacy, "Настройки конфиденциальности");  
    });  

    test('russian user directories documents key has correct value', () {  
      /// Verifies that the user directories documents key has the correct value.  
      final documents = TranslationRussian.russian["user"]["directories"]["documents"];  
      expect(documents, "Каталог документов");  
    });  

    test('russian user developer title key has correct value', () {  
      /// Verifies that the user developer title key has the correct value.  
      final developerTitle = TranslationRussian.russian["user"]["developer"]["title"];  
      expect(developerTitle, "Инструменты разработчика");  
    });  

    test('russian user id title key has correct value', () {  
      /// Verifies that the user id title key has the correct value.  
      final idTitle = TranslationRussian.russian["user"]["id"]["title"];  
      expect(idTitle, "Учётные данные приложения");  
    });  

    test('russian user language title key has correct value', () {  
      /// Verifies that the user language title key has the correct value.  
      final languageTitle = TranslationRussian.russian["user"]["language"]["title"];  
      expect(languageTitle, "Язык");  
    });  

    test('russian app_configuration key has correct value', () {  
      /// Verifies that the app_configuration key has the correct value.  
      final appConfiguration = TranslationRussian.russian["app_configuration"];  
      expect(appConfiguration, "Конфигурация приложения");  
    });  
  });  
}
