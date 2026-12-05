/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/menu/translation/menu.dart';
import 'package:core/apps/menu/translation/menu.dart';  
import 'package:core/core/apps/menu/translation/menu.dart';

void main() {  
  group('languagesMenuRegistry', () {  
    test('contains all expected languages', () {  
      /// Verifies that the registry includes all expected language keys.  
      expect(languagesMenuRegistry.containsKey('arabic'), isTrue);  
      expect(languagesMenuRegistry.containsKey('bengali'), isTrue);  
      expect(languagesMenuRegistry.containsKey('english'), isTrue);  
      expect(languagesMenuRegistry.containsKey('french'), isTrue);  
      expect(languagesMenuRegistry.containsKey('hindi'), isTrue);  
      expect(languagesMenuRegistry.containsKey('mandarin'), isTrue);  
      expect(languagesMenuRegistry.containsKey('portuguese'), isTrue);  
      expect(languagesMenuRegistry.containsKey('russian'), isTrue);  
      expect(languagesMenuRegistry.containsKey('spanish'), isTrue);  
      expect(languagesMenuRegistry.containsKey('urdu'), isTrue);  
    });  

    test('contains correct translation maps', () {  
      /// Verifies that each language key corresponds to a valid translation map.  
      final arabicMap = languagesMenuRegistry['arabic'];  
      expect(arabicMap, isNotNull);  
      expect(arabicMap!.isNotEmpty, isTrue);  

      final bengaliMap = languagesMenuRegistry['bengali'];  
      expect(bengaliMap, isNotNull);  
      expect(bengaliMap!.isNotEmpty, isTrue);  

      final englishMap = languagesMenuRegistry['english'];  
      expect(englishMap, isNotNull);  
      expect(englishMap!.isNotEmpty, isTrue);  

      final frenchMap = languagesMenuRegistry['french'];  
      expect(frenchMap, isNotNull);  
      expect(frenchMap!.isNotEmpty, isTrue);  

      final hindiMap = languagesMenuRegistry['hindi'];  
      expect(hindiMap, isNotNull);  
      expect(hindiMap!.isNotEmpty, isTrue);  

      final mandarinMap = languagesMenuRegistry['mandarin'];  
      expect(mandarinMap, isNotNull);  
      expect(mandarinMap!.isNotEmpty, isTrue);  

      final portugueseMap = languagesMenuRegistry['portuguese'];  
      expect(portugueseMap, isNotNull);  
      expect(portugueseMap!.isNotEmpty, isTrue);  

      final russianMap = languagesMenuRegistry['russian'];  
      expect(russianMap, isNotNull);  
      expect(russianMap!.isNotEmpty, isTrue);  

      final spanishMap = languagesMenuRegistry['spanish'];  
      expect(spanishMap, isNotNull);  
      expect(spanishMap!.isNotEmpty, isTrue);  

      final urduMap = languagesMenuRegistry['urdu'];  
      expect(urduMap, isNotNull);  
      expect(urduMap!.isNotEmpty, isTrue);  
    });  
  });  
}
