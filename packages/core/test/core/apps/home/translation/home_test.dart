/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the  
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/home/translation/home.dart';  

void main() {  
  group('home translation registry', () {  
    test('languagesHomeRegistry is initialized with core entries', () {  
      /// Verifies the registry starts with the expected core keys.  
      expect(languagesHomeRegistry.containsKey('arabic'), isTrue);  
      expect(languagesHomeRegistry.containsKey('bengali'), isTrue);  
      expect(languagesHomeRegistry.containsKey('english'), isTrue);  
      expect(languagesHomeRegistry.containsKey('french'), isTrue);  
      expect(languagesHomeRegistry.containsKey('hindi'), isTrue);  
      expect(languagesHomeRegistry.containsKey('mandarin'), isTrue);  
      expect(languagesHomeRegistry.containsKey('portuguese'), isTrue);  
      expect(languagesHomeRegistry.containsKey('russian'), isTrue);  
      expect(languagesHomeRegistry.containsKey('spanish'), isTrue);  
      expect(languagesHomeRegistry.containsKey('urdu'), isTrue);  
    });  
  });  
}
