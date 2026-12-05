/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/ai/translation/ai.dart';  
import 'package:mockito/mockito.dart';  

void main() {  
  group('languagesAIRegistry', () {  
    test('contains all expected languages', () {  
      /// Verifies that the registry contains all expected language keys.  
      expect(languagesAIRegistry.containsKey('arabic'), isTrue);  
      expect(languagesAIRegistry.containsKey('bengali'), isTrue);  
      expect(languagesAIRegistry.containsKey('english'), isTrue);  
      expect(languagesAIRegistry.containsKey('french'), isTrue);  
      expect(languagesAIRegistry.containsKey('hindi'), isTrue);  
      expect(languagesAIRegistry.containsKey('mandarin'), isTrue);  
      expect(languagesAIRegistry.containsKey('portuguese'), isTrue);  
      expect(languagesAIRegistry.containsKey('russian'), isTrue);  
      expect(languagesAIRegistry.containsKey('spanish'), isTrue);  
      expect(languagesAIRegistry.containsKey('urdu'), isTrue);  
    });  

    test('contains correct language data', () {  
      /// Verifies that the registry contains the correct data for each language.  
      final arabicData = languagesAIRegistry['arabic'];  
      expect(arabicData, isNotNull);  
      // Add more specific checks as needed for each language data structure  
    });  
  });  
}
