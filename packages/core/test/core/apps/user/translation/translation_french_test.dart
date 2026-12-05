/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/user/translation/translation_french.dart';
import 'package:core/apps/user/translation/translation_french.dart';  
import 'package:core/core/apps/user/translation/translation_french.dart';

void main() {  
  group('TranslationFrench', () {  
    test('french map contains expected keys', () {  
      /// Verifies the french map contains the expected keys.  
      expect(TranslationFrench.french.containsKey("type"), isTrue);  
      expect(TranslationFrench.french.containsKey("machine_name"), isTrue);  
      expect(TranslationFrench.french.containsKey("user"), isTrue);  
    });  

    test('french user menu_item key has correct value', () {  
      /// Verifies the french user menu_item key has the correct value.  
      expect(TranslationFrench.french["user"]["menu_item"], equals("Paramètres"));  
    });  

    test('french user title key has correct value', () {  
      /// Verifies the french user title key has the correct value.  
      expect(TranslationFrench.french["user"]["title"], equals("Paramètres"));  
    });  

    test('french user notifictions key has correct value', () {  
      /// Verifies the french user notifictions key has the correct value.  
      expect(TranslationFrench.french["user"]["notifictions"], equals("Notifications"));  
    });  

    test('french user privacy key has correct value', () {  
      /// Verifies the french user privacy key has the correct value.  
      expect(TranslationFrench.french["user"]["privacy"], equals("Paramètres de confidentialité"));  
    });  

    test('french user directories documents key has correct value', () {  
      /// Verifies the french user directories documents key has the correct value.  
      expect(TranslationFrench.french["user"]["directories"]["documents"], equals("Répertoire des documents"));  
    });  

    test('french user developer title key has correct value', () {  
      /// Verifies the french user developer title key has the correct value.  
      expect(TranslationFrench.french["user"]["developer"]["title"], equals("Outils développeur"));  
    });  

    test('french user id title key has correct value', () {  
      /// Verifies the french user id title key has the correct value.  
      expect(TranslationFrench.french["user"]["id"]["title"], equals("Identifiants de l'application"));  
    });  

    test('french user language title key has correct value', () {  
      /// Verifies the french user language title key has the correct value.  
      expect(TranslationFrench.french["user"]["language"]["title"], equals("Langue"));  
    });  

    test('french app_configuration key has correct value', () {  
      /// Verifies the french app_configuration key has the correct value.  
      expect(TranslationFrench.french["app_configuration"], equals("Configuration de l'application"));  
    });  
  });  
}
