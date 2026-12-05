/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/terms/translation/terms.dart';  

void main() {  
  group('terms/languages_terms_registry', () {  
    test('languagesTermsRegistry is initialized with core entries', () {  
      /// Verifies the registry starts with the expected core keys.  
      expect(languagesTermsRegistry.containsKey('arabic'), isTrue);  
      expect(languagesTermsRegistry.containsKey('bengali'), isTrue);  
      expect(languagesTermsRegistry.containsKey('english'), isTrue);  
      expect(languagesTermsRegistry.containsKey('french'), isTrue);  
      expect(languagesTermsRegistry.containsKey('hindi'), isTrue);  
      expect(languagesTermsRegistry.containsKey('mandarin'), isTrue);  
      expect(languagesTermsRegistry.containsKey('portuguese'), isTrue);  
      expect(languagesTermsRegistry.containsKey('russian'), isTrue);  
      expect(languagesTermsRegistry.containsKey('spanish'), isTrue);  
      expect(languagesTermsRegistry.containsKey('urdu'), isTrue);  
    });  
  });  
}
